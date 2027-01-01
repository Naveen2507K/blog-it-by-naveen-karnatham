class Post < ApplicationRecord
    MAX_TITLE_LENGTH = 125
    MAX_DESCRIPTION_LENGTH = 10_000

    validates :title,
        presence: true,
        length: {maximum: MAX_TITLE_LENGTH}

    validates :description,
        presence: true,
        length: {maximum: MAX_DESCRIPTION_LENGTH}

    validates :is_bloggable,
        inclusion: {in: [true, false]}
end

# Validate the presence of the title field. Also, make sure that it has a maximum length of 125 characters.
# Validate the presence of the description field. Also, make sure that it has a maximum length of 10000 characters.
# Validate the presence of the is_bloggable field. If you want to validate the presence of a boolean field, you will want to use validates_inclusion_of :field_name, in: [true, false].
