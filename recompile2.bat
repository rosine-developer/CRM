@echo off
break > sources.txt
for /R src %%f in (*.java) do echo "%%f" >> sources.txt
"C:\Program Files\Java\jdk-21\bin\javac.exe" --release 8 -cp "C:\Program Files\Apache Software Foundation\Tomcat 9.0\lib\*;C:\Program Files\Apache Software Foundation\Tomcat 9.0\webapps\CRM\WEB-INF\classes;C:\Program Files\Apache Software Foundation\Tomcat 9.0\webapps\CRM\WEB-INF\lib\*" -d "C:\Program Files\Apache Software Foundation\Tomcat 9.0\webapps\CRM\WEB-INF\classes" @sources.txt
echo Recompilation completed.
