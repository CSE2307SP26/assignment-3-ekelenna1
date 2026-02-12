# '
#Your script should perform the following tasks:

#1. Clone all of the repositories for the fake students using "student_keys.txt". Note that the URL for the repository looks like this: https://github.com/CSE2307SP26/WUSTL_KEY.git with the appropriate WUSTL_KEY substituted. 

#2. Each repository has two branches - the main branch and a branch called "cipher". Check out the cipher branch to see the students' actual code. 

#3. In the case that the student submitted the code past the deadline, you do not want to consider it in terms of grading. Therefore, you should only consider commits before the deadline of Wednesday February 12, 2026 at 10am Central Time. (HINT: There are multiple ways to do this, but some will be more straightforward than others. You are expected to do some searching online for solutions, so consider carefully what you are trying to do, then see if Google can help you out. ANOTHER BIG HINT: if you are using a long number that represents UNIX time then you are probably not doing it properly...) If the student submitted the assignment on time, then in this branch is a single file called Cipher.java. Compile this program as a Java class and run it for each student. It should run without any errors. If they did not submit it in time, they automatically get a 0.  

#5. Go through the student repositories and check for two things: 
#1) Is the specified output file (output.txt) there?
#2) Is the output in correct based on the given expected output (expected_output.txt)?

#6. If the output is correct, the student scores a 1. Otherwise, (either the assignment was late, the output did not exist, or the output was incorrect) the student scores a 0. Your script should print the student's grade once it is determined. 
#'
expected_output=$1
output=$2

while read -r key;
do
    repo_url="https://github.com/CSE2307SP26/${key}.git"
    git clone "$repo_url"

    git checkout cipher

    #if commit is after deadline, score = 0
    #else compile and run Cipher.java, check for output.txt, compare with expected_output.txt: 
        #if correct, score = 1 
        #else score = 0

    ON_TIME_COMMIT=$(git log -1 --before="2026-2-12 10:00:00" --format=%H)
    git checkout $ON_TIME_COMMIT

    if [-z "$ON_TIME_COMMIT"];
    then
        echo "Student $key didnt submit on time, score = 0."
    else
        javac Cipher.java
        java Cipher
        if [ -f output.txt ]; then
            if cmp -s output.txt expected_output.txt; then
                echo "Student $key right answer, scored 1."
            else
                echo "Student $key wrong answerscored 0."
            fi
        else
            echo "Student $key incorrect submission, scored 0."
        fi    
    fi

done < student_keys.txt

