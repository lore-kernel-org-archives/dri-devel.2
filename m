Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88E8F606A32D
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 09:34:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=pYtR1Q8c
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E194B10FCF0;
	Tue, 15 Dec 2026 09:34:11 +0000 (UTC)
Received: from mail-yw1-f171.google.com (mail-yw1-f171.google.com
 [209.85.128.171])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A86D210FCE9
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 09:34:05 +0000 (UTC)
Received: by mail-yw1-f171.google.com with SMTP id
 00721157ae682-8b5e346b658so5548377b3.3
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 01:34:05 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797327245; cv=none;
 d=google.com; s=arc-20260327;
 b=AqSBcgYt4pViVP/3mk/cyQf8rhJZtnAFisxLlftIlPtp22yyv55XWrBU7Zn8FYfK2I
 5MVJAvv7nT7s+9m2VpONMQ+vv7E+uY7eC4bOLiuv9L4W2LPv+rSkJTg9ssPQ2BbagHeO
 y/vDl4bcY0+NgtueoCdS1KLI2+vESJm4TVRd2tfVj9PKCD3J6T/C5aYtqJewWSS2IXaG
 Ny1XwSJxtBjAxmYPqzzV9FciWsziAYxv1R2rRfDHNsWDUOWzxvJYWb58v/gDiuBEZDmu
 ngo87TbbgZcTrvi2vEcBBc/8qAoFISqz92psCD85TIKSMwegcctcAGFbb8mFSBSIHhhJ
 Fipw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:dkim-signature;
 bh=SrfKmX1Df801EG4JM5RdGxEtq61hOakA8firG7T+AL8=;
 fh=/nvkpswoo733od0799rOVwTl9mNXU/vhoVY8oMFkXMw=;
 b=eyeBEMYEqldveLPXrVSN8EzQA7I9zHh/VcH+Qqovjft3S7BGWYtvlCx9GPrzJ1SXbB
 LP1ta/d0Jy6o4Q9ipVw80TmYFZx3YVLskkqVCR3rKlwT6KzbSgbXEhkpS6c76QuCpkql
 qdUqp8p/k+qesThUL/z+GIT6WwYDy3QcjJ9HJJhdsg3w6UDWPZpIdlLBHxzI07+tWyH5
 rcWj+f37JjjCx/fiHFjpWnnnh2v1jXRY5OHMKVmVkIkfgkFygOOcWTth2bGHx1cAGYrq
 h8irJ/olay+d00q6g+yU9vgkFkQr/eBRDBLrI71EdTK+p2aWn+yuNIU+wTE5kfg9qekm
 Ngdg==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797327245; x=1797932045; darn=lists.freedesktop.org;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=SrfKmX1Df801EG4JM5RdGxEtq61hOakA8firG7T+AL8=;
 b=pYtR1Q8cNOrYrys4QPt6jlo3dWhzjPdYmyDKu4ZElWhZePOmS5gD2bfUSOf8UWuglJ
 da2cbnowR0FQb9VcXecJT3smk5rnx0YsGcT+DRyhBum3riRf5mMb+XBhrvibOBOY7rVq
 8Ih5m7ZXED/Uz9JEf+P1etuoKmHgrokRXVLwQh79lPCsHQ3fQI2BPqtGsxE2DlVf5R2f
 625GTGwU8uPEUzVQCNMNV5rsV49W1OWfWLdmJXDTOthAJdQfuxXUuNhOQgq+WwZylCbq
 +7RvWUPsUQs/zOHdXexlnVoXdanvVWcnwEr7CCMX6uM4WhVZ8XqZeZ9iyzcGVJK57vQ6
 StHw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797327245; x=1797932045;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=SrfKmX1Df801EG4JM5RdGxEtq61hOakA8firG7T+AL8=;
 b=W5zSV7ELQW6ZQHrYIFQJHOQfygOZdeQnAMzHypSxuFUJGwhKTZyg2NuGVcR6RPmmN0
 pnPyLkDJX0P9PyD7JHECIp8IYi6jTZsptDjpHrqmUqPawTJA+W/0SECx81IhPPPp251P
 jiX4jNr+JKcpNq64irT5jTXxsNAKR0uWLG5uWmMz/g72eZW81Pq1To+JNSswvSFDlUBO
 z48ZYFH0+0m2yXS1vcRXfM2B6DTBRW8lbjdHw6qjSlshod67zbn+EdHkseVUyX1no6O2
 xejy5YjL8NcAvAQNfU3tUS4hYvsf34NUf8xKnWZFV1+QDwJBequB1vfqWMnJW/WIQsCw
 oB2w==
X-Forwarded-Encrypted: i=1;
 AL+hErH9/fnoqaqSwYsm767u7KM+Tesmszl2Ud0s64NhkMYfJTiJZtVQJ81driCj9VJyj6vQ8WBR74vQFGI=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uFeVvdyeKXhOz21BS7+s1DZbYRmw7J2v0y0Pk1mbgfR2QH8M1cD
 ba++j7Hqg6BiK9tyfr9G6FT/k1K+HdSxCZfntqeWMATGbkwe0VQ1HpMnS4QTwN17URgNrhOho62
 U5LmuPhOdmRNCdnd4BZZhNIfBn57tqT9nTXhlA4YRgw==
X-Gm-Gg: AZFdTZeUVWXb+gjGpOqSVuwUhH3TFU2yoFEKX3LjP4lXgubDut89YcVvC6jCDLA9PbJ
 jF8HmbcFTtgA0eIrdLw+g3e1EgIteMxCLn8xLITUgnyjjhcR+D6QuPb80P1Z3dvig1Knr9fYP7z
 QB4lgsM6sV4gPYtip2uAhIhb80Z9KFqV8bVI8+H/JM92LlWOpcJM/6zaNJg6xeq1XXAOBFJb1ya
 dz09Ig3sYnhzWxrufuOHzpOBXyxX0Qv0L4KrTWQf2SAF5eQuLeogaPCaG11oZux0TwE3RVx+QC/
 0iV4ItC9d6LbOmfeAxJEZncqD1//3ZJXOq2viMASWFnq/NjbGns8HObHOMUu4mQfiD2Ba+HoFwr
 U6ZPW6tc1DpyxQb4NEc3q6zC+DoUNSVFUVIXW27ITxw==
X-Received: by 2002:a05:690c:c617:b0:8b5:635b:4ec7 with SMTP id
 00721157ae682-8b7a5cdd060mr5892257b3.44.1797327244671; Tue, 15 Dec 2026
 01:34:04 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261112-cwb-upstream-v1-0-a6a88d928aa4@linaro.org>
 <CABymUCNmJa+9tvTtnJ1jP8=_sFYKJ33ZkowjMwmLUYOsG4GKdg@mail.gmail.com>
In-Reply-To: <CABymUCNmJa+9tvTtnJ1jP8=_sFYKJ33ZkowjMwmLUYOsG4GKdg@mail.gmail.com>
From: Jun Nie <jun.nie@linaro.org>
Date: Tue, 15 Dec 2026 17:33:53 +0800
X-Gm-Features: Aa3M54rMVvi9Lb0CzPT_R1mkXaybcJZvqxNIargfneROSlH9Wh2xV6pTkj0e27o
Message-ID: <CABymUCNN+F46Mi7zX3bivvp7f_gu3N1=cgjPUXGJzTsoBRhjaA@mail.gmail.com>
Subject: Re: [PATCH 0/8] drm/msm/dpu: Support dual writeback for quad-pipe case
To: Rob Clark <robin.clark@oss.qualcomm.com>,
 Dmitry Baryshkov <lumag@kernel.org>, 
 Abhinav Kumar <abhinav.kumar@linux.dev>, Jessica Zhang <jesszhan0024@gmail.com>,
 Sean Paul <sean@poorly.run>, Marijn Suijten <marijn.suijten@somainline.org>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Neil Armstrong <neil.armstrong@linaro.org>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org, 
 freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
X-BeenThere: dri-devel@lists.freedesktop.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: Direct Rendering Infrastructure - Development
 <dri-devel.lists.freedesktop.org>
List-Archive: <https://lists.freedesktop.org/archives/dri-devel>
List-Post: <mailto:dri-devel@lists.freedesktop.org>
List-Help: <mailto:dri-devel-request@lists.freedesktop.org?subject=help>
List-Subscribe: <https://lists.freedesktop.org/mailman/listinfo/dri-devel>,
 <mailto:dri-devel-request@lists.freedesktop.org?subject=subscribe>
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Dmitry,

Any comments on this patch set? Thanks!

- Jun
