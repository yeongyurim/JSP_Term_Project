package dao;

import com.oreilly.servlet.multipart.FileRenamePolicy;
import java.io.File;

public class MyRenamePolicy implements FileRenamePolicy {
    private String userId;
    public MyRenamePolicy(String userId) {
        this.userId = userId;
    }
    public MyRenamePolicy() {
        this.userId = "unknown"; // 기본값 설정
    }
    @Override
    public File rename(File originalFile) {
        String originalName = originalFile.getName();
        String ext = "";
        int dot = originalName.lastIndexOf(".");
        if (dot != -1) {
            ext = originalName.substring(dot);
        }
        String newName = userId + ext;
        return new File(originalFile.getParent(), newName);
    }
    public void setUserId(String userId) {
        this.userId = userId;
    }
}