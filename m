Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB8DC606A31A
	for <dri-devel@archiver.kernel.org>; Mon, 30 Nov 2026 22:04:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=H8D59N25
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 374D810E12D;
	Mon, 30 Nov 2026 22:04:20 +0000 (UTC)
Received: from mail-ej1-f44.google.com (mail-ej1-f44.google.com
 [209.85.218.44])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A848C10E12D
 for <dri-devel@lists.freedesktop.org>; Mon, 30 Nov 2026 22:04:13 +0000 (UTC)
Received: by mail-ej1-f44.google.com with SMTP id
 a640c23a62f3a-c513a854320so829250666b.0
 for <dri-devel@lists.freedesktop.org>; Mon, 30 Nov 2026 14:04:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=chromium.org; s=google; t=1796076252; x=1796681052;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=LXud998Jn1V1d7I7cGW9Jv9k7OHeW9YnhgdgKMCKK1I=;
 b=H8D59N25VFXk4RI0mc3tISOXsGLNxvwRCcDciuL2E0doa0wIxYX1/klrE2pgpX7PVD
 opX0rlsYcPLPP+E/0t1Tf1gOKOhVG6rSEfyUP25TPzfAU5auAuDvyzG8T6cARrAiVziB
 n/+Sx1UgDEd0UPcwP3zlii5IsGDthTSbLcuHY=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796076252; x=1796681052;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=LXud998Jn1V1d7I7cGW9Jv9k7OHeW9YnhgdgKMCKK1I=;
 b=N9s9eGVeceNAk+0sXXrpUWwVf2BIor3kh2JeEdRfyT78K4cdH2nb6m9tJBbi3raN71
 6jxPaegdtktL7/pgxjT643mS5aYodj0my9msFDFNE5nY9Zk8oHz/v8/A72kM0jUhxzmQ
 sn0ml3b50Z84EYsM+MrzZiErTMDkabRDEOEg9VDqx14KHNyqhKRtdaV+lkw9hbAotmCe
 i/1Qh7JOTqNEVhDpKFlaP61va7mf5lV2xCH1v+mpx44GVMDvrqFzA5CKnxUcB9JC0S/K
 nRHyhlG/FW0f8hr/z963U3WO+Oiack0GHAZvL4FL2KEr3CdaM5U3w1ittX2fFNWd4Tq1
 xsLw==
X-Forwarded-Encrypted: i=1;
 AL+hErG5cYlt+f+4Xs2j+UWZE+5H5c+/VIinlDZzaxkGYUrfj2iUU9jChpcvQlUEWr5HjQAppa6WWUJXlFM=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z/bn1fnnOFWNok+jCUEwHio401wIwElKjJnZ2Qp5/HcdQF2PY/9
 0l82jkRyueKub7KAxQmCFYBHlgaVxthbyeXi650wZT3mMg1gbNM+gsdiIfWc60DMyojQA38ZTgX
 hazjPlQ==
X-Gm-Gg: AZFdTZdrBabpTku02OKOcKHzualrovWyO1DvT5PzRssMafaQbqtpq8CGa02QJQM9ALa
 WYIZKUxz/uFWU00btoiWCGLyGfqBrSHw3g4o1b2mSTW+JMd6ybO8BNu+DTKqXHNCSv+bFcMC0sY
 PgFbab/2L+8G+e48jFNvCrjAxB83Po+yLURbiHYrBnRzP4r/F1q26Y84iZTWIUZSwL6aY/8cErD
 yjZkmEiq5uxOmHJdlZQKZD9CNfr87ZOC1uOXtDoWFIpARFLLJY/n2uyGWXYNAaYI5XsTfrqPipo
 N6yzBDCmd/VFr4L1ms/qI7S7UAZYRageWHwGRgs3OzEO8qbh8ByZv2EtSSOfGHuG3UYUXuJRaWS
 HM0ntSLz6OglDo7rgLgawqzXzsHEwFwvGdFpG7o7yj6WtoXybCbHjlUGDLA0qpI551lEN6r5YnH
 Ge3kPCt4pynCv/nYNpuIEFAsNjoPDsc6e0FfL5aFGoD9j0rE7JM5NN9phPuVuN916kNWiYvIPNf
 VhsGWnSGlKYvNOwIFvrlDlm4zR3m48RImzhjQSwH1CwcwaXTNf6dbict/MuET2ObKr2gE2v0yOb
 ItCgnWgMA4hYXiXie37kg88vJD+UkQpAs5hAdR95i5n2meJCCMoDL4MJsJQ++HssUHRy
X-Received: by 2002:a17:906:7944:b0:c41:8e21:4d58 with SMTP id
 a640c23a62f3a-c513a41edc0mr2792740466b.5.1796076251907; 
 Mon, 30 Nov 2026 14:04:11 -0800 (PST)
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com.
 [209.85.221.53]) by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c513afc2d97sm1178807666b.59.2026.11.30.14.04.10
 for <dri-devel@lists.freedesktop.org>
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 30 Nov 2026 14:04:11 -0800 (PST)
Received: by mail-wr1-f53.google.com with SMTP id
 ffacd0b85a97d-490d59c3f0aso5111984f8f.1
 for <dri-devel@lists.freedesktop.org>; Mon, 30 Nov 2026 14:04:10 -0800 (PST)
X-Forwarded-Encrypted: i=1;
 AL+hErEHqRfKtYEfO+xAI6GPdbnMxsNQyGjqQBHNEqyL907v3PHSxX0dT8w0mP2GOZayWbPTbpJssBRP4PE=@lists.freedesktop.org
X-Received: by 2002:adf:e009:0:10b0:4a9:2728:fdfc with SMTP id
 ffacd0b85a97d-4abb4c7af34mr47686794f8f.28.1796076249495; Mon, 30 Nov 2026
 14:04:09 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261130083913.3428723-1-zhouhaikun5@huaqin.corp-partner.google.com>
In-Reply-To: <20261130083913.3428723-1-zhouhaikun5@huaqin.corp-partner.google.com>
From: Doug Anderson <dianders@chromium.org>
Date: Mon, 30 Nov 2026 14:03:57 -0800
X-Gmail-Original-Message-ID: <CAD=FV=W0Ho5W=S60JMApwatsGAtYNjdJekHNMD9+BLn-tNEW9Q@mail.gmail.com>
X-Gm-Features: Aa3M54owuVF3qQ4wMP6pabcw4MfolukovIq1frWFHigskQMiwFjU18zPjaZvOhE
Message-ID: <CAD=FV=W0Ho5W=S60JMApwatsGAtYNjdJekHNMD9+BLn-tNEW9Q@mail.gmail.com>
Subject: Re: [PATCH] drm/panel-edp: Add edp panels used by mt8189 Chromebooks
To: Haikun Zhou <zhouhaikun5@huaqin.corp-partner.google.com>
Cc: neil.armstrong@linaro.org, sam@ravnborg.org, 
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
 daniel@ffwll.ch, airlied@gmail.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

On Mon, Nov 30, 2026 at 12:40=E2=80=AFAM Haikun Zhou
<zhouhaikun5@huaqin.corp-partner.google.com> wrote:
>
> Add a few generic edp panels used by mt8189 chromebooks, For
> BOE-NV122WU0-M40 the enable timing required 50ms and disable timing
> required 100ms. For CMN-N122JCA-ENLC1 the enable timing required 80ms
> and pre_unprepare timing 100ms. For CSW-MNC207QS3-2 the enable timing
> required 50ms. For HKC-MB122DS01-1 the enable timing required 80ms.
> For TMA-TM122VDXP01 the enable timing required 80ms and pre_unprepare
> timing 100ms.
>
> BOE NV122WU0-M40:
> edid-decode (hex):
> 00 ff ff ff ff ff ff 00 09 e5 02 39 00 00 00 00
> 29 24 01 04 a5 1a 10 78 03 04 83 9b 5e 57 94 25
> 1e 4f 54 00 00 00 01 01 01 01 01 01 01 01 01 01
> 01 01 01 01 01 01 9c 3e 80 c8 70 b0 3c 40 30 20
> 36 00 07 a4 10 00 00 1a 00 00 00 fd 00 28 3c 4c
> 4c 10 01 0a 20 20 20 20 20 20 00 00 00 fe 00 42
> 4f 45 20 43 51 0a 20 20 20 20 20 20 00 00 00 fc
> 00 4e 56 31 32 32 57 55 30 2d 4d 34 30 0a 01 a7
>
> 70 20 79 02 00 20 00 0c 9a 0e 00 02 39 00 00 00
> 00 29 1a 00 21 01 1d 44 0a 6a 06 80 07 b0 04 80
> ae 79 5d 85 e5 91 5a e2 1b 02 35 54 00 80 00 80
> 00 80 12 78 26 00 09 02 00 00 00 00 00 00 00 00
> 22 00 14 0f 72 02 85 7f 07 c7 00 2f 00 1f 00 af
> 04 3b 00 02 00 05 00 81 00 15 74 1a 00 00 03 01
> 28 3c 00 00 00 00 00 00 3c 00 00 00 00 ad 00 00
> 00 00 00 00 00 00 00 00 00 00 00 00 00 00 7c 90
>
> CMN N122JCA-ENLC1:
> edid-decode (hex):
> 00 ff ff ff ff ff ff 00 0d ae 4d 12 00 00 00 00
> 1a 24 01 04 a5 1a 10 78 03 0a f5 9e 5c 52 8b 24
> 1e 50 54 00 00 00 01 01 01 01 01 01 01 01 01 01
> 01 01 01 01 01 01 42 3c 80 a0 70 b0 24 40 30 20
> a6 00 06 a4 10 00 00 18 00 00 00 fd 00 28 3c 4b
> 4b 10 01 0a 20 20 20 20 20 20 00 00 00 00 00 00
> 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 fc
> 00 4e 31 32 32 4a 43 41 2d 45 4e 4c 43 31 01 a9
>
> 70 20 79 02 00 20 00 0c 44 93 8d 4d 12 00 00 00
> 00 1a 1a 00 21 00 1d 44 0a 6a 06 80 07 b0 04 80
> df e9 5b 26 85 8b 4d b2 1e 02 35 54 00 80 00 80
> 00 80 12 78 26 00 09 02 00 00 00 00 00 00 00 00
> 22 00 14 94 5a 02 05 7f 07 9f 00 2f 00 1f 00 af
> 04 23 00 09 00 05 00 81 00 15 74 1a 00 00 03 01
> 28 3c 00 00 00 00 00 00 3c 00 00 00 00 8d 00 00
> 00 00 00 00 00 00 00 00 00 00 00 00 00 00 78 90
>
> CSW MNC207QS3-2:
> edid-decode (hex):
> 00 ff ff ff ff ff ff 00 0e 77 06 12 00 00 00 00
> 10 24 01 04 a5 1a 10 78 03 8a d5 9c 5e 59 90 25
> 1b 50 54 00 00 00 01 01 01 01 01 01 01 01 01 01
> 01 01 01 01 01 01 ae 3f 80 18 71 b0 23 40 30 20
> 36 00 07 a4 10 00 00 1a 00 00 00 fd 00 28 3c 4b
> 4b 11 01 0a 20 20 20 20 20 20 00 00 00 fe 00 43
> 53 4f 54 20 54 39 0a 20 20 20 20 20 00 00 00 fc
> 00 4d 4e 43 32 30 37 51 53 33 2d 32 0a 20 01 17
>
> 70 20 79 02 00 20 00 0c 40 8b f6 06 12 00 00 00
> 00 10 1a 00 21 00 1d 44 0a 6a 06 80 07 b0 04 80
> c7 f9 5d 9a 65 90 5a 22 1b 02 45 54 00 80 00 80
> 00 80 12 78 26 00 09 02 00 00 00 00 00 00 00 00
> 22 00 14 cc 7c 02 05 7f 07 17 01 2f 80 1f 00 af
> 04 22 00 02 00 05 00 81 00 15 74 1a 00 00 03 01
> 28 3c 00 00 00 00 00 00 3c 00 00 00 00 80 00 00
> 00 00 00 00 00 00 00 00 00 00 00 00 00 00 51 90
>
> HKC MB122DS01-1:
> edid-decode (hex):
> 00 ff ff ff ff ff ff 00 21 63 01 36 00 00 00 00
> 00 24 01 04 a5 1b 11 78 03 20 85 9f 5c 59 93 26
> 22 50 54 00 00 00 01 01 01 01 01 01 01 01 01 01
> 01 01 01 01 01 01 42 3c 80 a0 70 b0 24 40 30 20
> 46 00 0d ae 10 00 00 18 00 00 00 fd 00 28 3c 4a
> 4a 0f 01 0a 20 20 20 20 20 20 00 00 00 fe 00 48
> 4b 43 20 4d 59 0a 20 20 20 20 20 20 00 00 00 fc
> 00 4d 42 31 32 32 44 53 30 31 2d 31 0a 20 01 df
>
> 70 20 79 02 00 20 00 0c a1 37 f0 01 36 00 00 00
> 00 00 1a 00 21 00 1d 82 0a cc 06 80 07 b0 04 00
> f0 79 5c 91 f5 92 66 12 22 02 45 54 00 80 00 80
> 00 80 12 78 26 00 09 02 00 00 00 00 00 00 00 00
> 22 00 14 8b 5a 02 e5 7f 07 9f 00 2f 00 1f 00 af
> 04 23 00 03 00 05 00 81 00 15 74 1a 00 00 03 01
> 28 3c 00 00 00 00 00 00 3c 00 00 00 00 ad 00 00
> 00 00 00 00 00 00 00 00 00 00 00 00 00 00 34 90
>
> TMA TM122VDXP01:
> edid-decode (hex):
> 00 ff ff ff ff ff ff 00 51 a1 61 21 00 00 00 00
> 1b 24 01 04 a5 1a 10 78 03 cd 4a 99 5b 55 94 27
> 1f 50 55 00 00 00 01 01 01 01 01 01 01 01 01 01
> 01 01 01 01 01 01 6d 3d 80 a0 70 b0 3c 40 30 20
> 36 00 07 a4 10 00 00 1a 00 00 00 fd 00 28 3c 4c
> 4c 10 01 0a 20 20 20 20 20 20 00 00 00 10 00 00
> 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 fc
> 00 54 4d 31 32 32 56 44 58 50 30 31 0a 20 01 70
>
> 70 20 79 02 00 20 00 0c dc 36 43 61 21 00 00 00
> 00 00 1a 00 21 00 1d 44 0a 6a 06 80 07 b0 04 00
> 9e e9 5a 5c 45 94 73 02 1f 06 85 55 00 80 00 80
> 00 80 12 78 26 00 09 02 00 00 00 00 00 00 00 00
> 22 00 14 41 66 02 85 7f 07 9f 00 2f 00 1f 00 af
> 04 3b 00 02 00 05 00 2b 00 06 27 00 28 3b 00 00
> 81 00 15 74 1a 00 00 03 01 28 3c 00 00 00 00 00
> 00 3c 00 00 00 00 8d 00 00 00 00 00 00 00 70 90
>
> Signed-off-by: Haikun Zhou <zhouhaikun5@huaqin.corp-partner.google.com>
> ---
>  drivers/gpu/drm/panel/panel-edp.c | 5 +++++
>  1 file changed, 5 insertions(+)

Patch doesn't apply cleanly against drm-misc-next. I could probably
resolve this myself, but it's better if you send a v2 where it's
resolved.

Also: please make the subject line a little less generic. The easiest
way to do that might be to break up into separate patches.

-Doug
