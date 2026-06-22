public class ResponseWrapper{
        public Integer Success_Count=0;
        public Integer Failed_Count=0;
        public RecordsList [] records=new List<RecordsList>();
        
        public class RecordsList{
            public String record;
            public String error;
        }
    }