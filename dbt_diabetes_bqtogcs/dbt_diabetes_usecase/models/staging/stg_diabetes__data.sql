with source as (

    select * from {{ source('dbt_diabetes_dataset', 'diabetes_data') }}

),

renamed as (

    select
    PatientID,
        Pregnancies,
        PlasmaGlucose,
        DiastolicBloodPressure,
        TricepsThickness,
        SerumInsulin,
        BMI,
        DiabetesPedigree,
        Age,
        Diabetic,
        -- Add data quality flags
        case 
            when PlasmaGlucose = 0 then 1 
            else 0 
        end as glucose_missing_flag,
        case 
            when DiastolicBloodPressure = 0 then 1 
            else 0 
        end as bp_missing_flag,
        case 
            when BMI = 0 then 1 
            else 0 
        end as bmi_missing_flag,
        -- Add calculated fields
        case
            when BMI < 18.5 then 'Underweight'
            when BMI between 18.5 and 24.9 then 'Normal'
            when BMI between 25.0 and 29.9 then 'Overweight'
            when BMI >= 30.0 then 'Obese'
            else 'Unknown'
        end as bmi_category,
        case
            when Age < 30 then 'Young'
            when Age between 30 and 50 then 'Middle-aged'
            when Age > 50 then 'Senior'
            else 'Unknown'
        end as age_group,
        -- Add timestamp for processing
        current_timestamp() as processed_at

    from source
    where PatientID is not null


)

select * from renamed