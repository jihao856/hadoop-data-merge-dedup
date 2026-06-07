#!/bin/bash
# Hadoop 数据合并与去重 全套运行脚本
# 实验环境：Ubuntu 20.04 + JDK8 + Hadoop3.2.1

# 1. 环境变量生效
source /etc/profile

# 2. 代码编译
cd ~/桌面/hadoop-data-merge-dedup
javac -cp "$HADOOP_HOME/share/hadoop/common/*:$HADOOP_HOME/share/hadoop/mapreduce/*:$HADOOP_HOME/share/hadoop/common/lib/*" src/com/dedup/*.java

# 3. 打包 Jar
jar -cvf DataMergeDedup.jar -C src/ .

# 4. 清理历史输出目录，执行合并任务
hdfs dfs -rm -r /merge/out
hadoop jar DataMergeDedup.jar com.dedup.MergeMR

# 5. 执行去重任务
hdfs dfs -rm -r /dedup/out
hadoop jar DataMergeDedup.jar com.dedup.DedupMR

# 6. 结果统计查询
echo "===== 合并后数据总行数 ====="
hdfs dfs -cat /merge/out/part-r-00000 | wc -l

echo "===== 去重后数据总行数 ====="
hdfs dfs -cat /dedup/out/part-r-00000 | wc -l
