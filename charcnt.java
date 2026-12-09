// Open Eclipse on Cloudera VM and go to File → New → Java Project.

// Set Project name to Charcount (default location: /home/cloudera/workspace/Charcount, JRE: JavaSE-1.7) and click Finish.

// Right-click Charcount/src → New → Package → Name: cc → Finish.

// Right-click package cc → New → Class → Name: charcnt → Finish.

// charcnt.java:

package cc;

import java.io.IOException;
import org.apache.hadoop.conf.Configuration;
import org.apache.hadoop.fs.Path;
import org.apache.hadoop.io.IntWritable;
import org.apache.hadoop.io.LongWritable;
import org.apache.hadoop.io.Text;
import org.apache.hadoop.mapreduce.Job;
import org.apache.hadoop.mapreduce.Mapper;
import org.apache.hadoop.mapreduce.Reducer;
import org.apache.hadoop.mapreduce.lib.input.FileInputFormat;
import org.apache.hadoop.mapreduce.lib.output.FileOutputFormat;

public class charcnt {

    public static class CharMapper extends Mapper<LongWritable, Text, Text, IntWritable> {
        private final static IntWritable one = new IntWritable(1);
        private Text character = new Text();

        public void map(LongWritable key, Text value, Context context)
                throws IOException, InterruptedException {
            String line = value.toString();
            for (char c : line.toCharArray()) {
                if (c != ' ') {
                    character.set(String.valueOf(c));
                    context.write(character, one);
                }
            }
        }
    }

    public static class CharReducer extends Reducer<Text, IntWritable, Text, IntWritable> {
        public void reduce(Text key, Iterable<IntWritable> values, Context context)
                throws IOException, InterruptedException {
            int sum = 0;
            for (IntWritable val : values) {
                sum += val.get();
            }
            context.write(key, new IntWritable(sum));
        }
    }

    public static void main(String[] args) throws Exception {
        Configuration conf = new Configuration();
        Job job = Job.getInstance(conf, "Character Count");
        job.setJarByClass(charcnt.class);
        job.setMapperClass(CharMapper.class);
        job.setReducerClass(CharReducer.class);
        job.setOutputKeyClass(Text.class);
        job.setOutputValueClass(IntWritable.class);
        FileInputFormat.addInputPath(job, new Path(args[0]));
        FileOutputFormat.setOutputPath(job, new Path(args[1]));
        System.exit(job.waitForCompletion(true) ? 0 : 1);
    }
}


// Step 3: Add External Hadoop JARs
// Right-click the Charcount project → Properties → Java Build Path → Libraries tab.

// Click Add External JARs..., navigate to /usr/lib/hadoop, and add:

// hadoop-common-2.6.0-cdh5.13.0.jar

// hadoop-common.jar

// hadoop-core-2.6.0-mr1-cdh5.13.0.jar

// hadoop-common-2.6.0-cdh5.13.0-tests.jar

// Click OK to clear all red import errors

// Step 4: Export as JAR File
// Right-click the Charcount project → Export.

// Expand Java → select JAR file → click Next.

// Check the Charcount project and set JAR file destination to /home/cloudera/workspace/charcnt.jar.

// Click Finish.

// Step 5: Terminal Commands (Upload Input, Run Job, Check Output)

// 1. Create the local input file (Test.txt):

// cat <<EOF > Test.txt
// Hi my Name is Soham.
// MY HI
// Peanuts
// Peanuts
// Life is Great!!!
// How are you?
// Peanuts!!
// EOF

// hadoop fs -copyFromLocal Test.txt /user/cloudera/
// hadoop fs -ls
// hadoop jar /home/cloudera/workspace/charcnt.jar cc.charcnt /user/cloudera/Test.txt output1
// hadoop fs -cat /user/cloudera/output1/part-r-00000