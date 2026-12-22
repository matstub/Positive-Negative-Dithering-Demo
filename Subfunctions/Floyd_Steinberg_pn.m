function dit = Floyd_Steinberg_pn(img)
[h, w] = size(img);
dit = zeros(h, w);
for j = 1:h
    if mod(j,2)
        for i = 1:w
            dit(j,i)=round(img(j,i));
            err = img(j,i) - dit(j,i);
            if j<h
                if i==1 
                    img(j,i+1) = img(j,i+1) + 7/13 *err;
                    img(j+1,i) = img(j+1,i) + 5/13 *err; 
                    img(j+1,i+1) = img(j+1,i+1) + 1/13 *err; 
                elseif i==w 
                    img(j+1,i-1) = img(j+1,i-1) + 3/8 *err;
                    img(j+1,i) = img(j+1,i) + 5/8 *err;
                else
                    img(j,i+1) = img(j,i+1) + 7/16 *err;
                    img(j+1,i-1) = img(j+1,i-1) + 3/16 *err;
                    img(j+1,i) = img(j+1,i) + 5/16 *err;
                    img(j+1,i+1) = img(j+1,i+1) + 1/16 *err;
                end
            else
                if i<w
                    img(j,i+1) = img(j,i+1) + err;
                end
             end
        end
    else
        for i = w:-1:1
            dit(j,i)=round(img(j,i));
            err = img(j,i) - dit(j,i);
            if j<h
                if i==w
                    img(j,i-1) = img(j,i-1) + 7/13 *err;
                    img(j+1,i) = img(j+1,i) + 5/13 *err;
                    img(j+1,i-1) = img(j+1,i-1) + 1/13 *err;
                elseif i==1
                    img(j+1,i+1) = img(j+1,i+1) + 3/8 *err;
                    img(j+1,i) = img(j+1,i) + 5/8 *err;
                else
                    img(j,i-1) = img(j,i-1) + 7/16 *err;
                    img(j+1,i+1) = img(j+1,i+1) + 3/16 *err;
                    img(j+1,i) = img(j+1,i) + 5/16 *err;
                    img(j+1,i-1) = img(j+1,i-1) + 1/16 *err;
                end
            else
                if i>1
                    img(j,i-1) = img(j,i-1) + err;   
                end
             end
        end
    end
end
dit=max(dit,0);
dit=logical(dit);
end
