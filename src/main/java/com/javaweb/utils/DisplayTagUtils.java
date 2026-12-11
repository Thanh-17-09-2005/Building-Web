package com.javaweb.utils;

import com.javaweb.model.dto.AbstractDTO;
import org.apache.commons.lang3.StringUtils;
import org.displaytag.tags.TableTagParameters; //=============
import org.displaytag.util.ParamEncoder;

import jakarta.servlet.http.HttpServletRequest;

public class DisplayTagUtils {

    //private static final Logger log = Logger.getLogger(DisplayTagUtils.class);

    public static <T> void of(HttpServletRequest request, AbstractDTO<T> dto) {
        if (dto != null) {
            String sPage = request.getParameter(new ParamEncoder(dto.getTableId()).encodeParameterName(TableTagParameters.PARAMETER_PAGE));
            int page = 1;

            if (StringUtils.isNotBlank(sPage)) {
                try {
                    page = Math.max(1, Integer.parseInt(sPage));
                } catch (NumberFormatException ignored) {
                    // Keep the first page when the requested page is invalid.
                }
            }

            dto.setPage(page);
        }
    }
}