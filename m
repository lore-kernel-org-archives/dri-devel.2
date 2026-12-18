Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38C93606A32D
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 19:18:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=l9UcuFal
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7DC80113A13;
	Fri, 18 Dec 2026 19:17:55 +0000 (UTC)
Received: from mail-qt1-f176.google.com (mail-qt1-f176.google.com
 [209.85.160.176])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5DEBE10E7A9
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 19:17:25 +0000 (UTC)
Received: by mail-qt1-f176.google.com with SMTP id
 d75a77b69052e-5430f70c827so23600431cf.2
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 11:17:25 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797621444; cv=none;
 d=google.com; s=arc-20260327;
 b=nkmCIIoyHX8bi3OorBFb0fb8Yt9KR2+6vK5pPuG2GNwsS0lgfUEIEg2GGDHyGLpACe
 +3uXpdfMl26HIWxEtkdBWNQpXo7iRp0/HZKWSuVsWf9+zEnU/Hn27Ajmz+LeAIcSCDzx
 Is61zC7QKRgYiLzeaJyjG00EnO4z6dcz9ua0yZazwxHwOn9TRMWaqA7EEEqqOxG9chou
 Zg4i6IxCClqNM2k2PYAosYi9txeSdxzu05cQzax8tcLqIZNzi2bUKBF2LqcTXXjEtuBi
 e5jHC6IK/4AHONAJmOp9lP/1xq04PmLZqIT+qDHz7JJMLNcnbZyCFE3nj/4I73lr6RzY
 5N/w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:mime-version:references
 :in-reply-to:dkim-signature;
 bh=JZ5J9vyN7/KFW40Yf1Hd1oKNB2ooXhaWaymYI++8WP4=;
 fh=+zHJqNeXdq+j60Lq1snab1v+wUwTH6tn1dCEG9v8d1Q=;
 b=KMFlBZ+RnBvcQdin10UmKp2SU1Euxm3XxXTEdJ9PpoFlK7UvyIgGZPjncsu/KVdWCE
 hxLq8OLNmF/AShTbAW38lNdSiIba5gNyzHmU8Jf1dhQYrxzj0KEZ0cwHsasT05jZfpWt
 xPsnjP1OnyNUqLFykAL35ErGlyL4oZiLXbeUGSVbwPxXaBP7kMEumnMWfh+jf5FAldb3
 n9z4iOsV4elNCtY9XebwYF5pTJQxpoC5c7i7hU594W9wqFnyk3OU9z8Rlukz750hF30y
 3YcTUamCVtg24odjGoQTwKEvnPPaq7UpkvhG1qzES2r9T02NC8Mn5TwR00x0PYpvU0SA
 yXTA==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797621444; x=1798226244;
 darn=lists.freedesktop.org; 
 h=content-type:cc:to:subject:message-id:date:from:mime-version
 :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=JZ5J9vyN7/KFW40Yf1Hd1oKNB2ooXhaWaymYI++8WP4=;
 b=l9UcuFalYapWCx84kjGtwd7V8WmlCtrp08Gk1Nu3GHpWh/Xvtqyb1a14tp5CoqEbqC
 0wHlU3FxBBrzMFsHdnz2TL+akgtDsKRe74Kd0mZt7/qrXOYuHnCe6mbr0G1zAJPpKLZ1
 coO0/hKePR2+rMGqhhpy3uRP0k7Z6bDTtS86Bx16SSlXzaczZ96IkfWoHYdLHal6Ok65
 pLSX+3TVLkYpxjFaywzxb9DyckO0A5uMi0Um5SUU15TuY4fCObbRmTDTLz3j0Ij13+sT
 HBoqpEOtjtWHFhF7BprcS/JcFL1+FtpYxau3aSWk9KoFW1O1A16PxutvBALVKqqKZ95u
 MzIQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797621444; x=1798226244;
 h=content-type:cc:to:subject:message-id:date:from:mime-version
 :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=JZ5J9vyN7/KFW40Yf1Hd1oKNB2ooXhaWaymYI++8WP4=;
 b=0+KDopCONBBnjbDOqSO4GX078alsagzJFmYUDMgj6rOcYjPKhuQMd2VRkCeYDgfL+a
 FcFidXIj+aExvYBLyo/EIYnJGt26FO/SGdenGp8D8+gNERofHiQ6xkJMNHfnksFAZikb
 /7TCK6QxqZ6Sk36hnicQcBCyCu4838vyvY4bgTPq/7WxqkMU6fTT6Z9wk7GrsLAZO66u
 HdbdEfS5AV3zoHumlL61dSrcv0SMo5LGoqDzAaaNp/FBBz80gilWSk6V74TysK70vTLx
 0G/t7QhUbjijxZ3kaG9GJ3bsDr1pqN84ViduQq+H4+tpeGPcySIX6VOpUilXXCNhvk7R
 z2kw==
X-Forwarded-Encrypted: i=1;
 AL+hErFDpeR59fCXXAPblDkQVEBtHo/7pH7FDfTfPCr38Nj2X19il4t30gh7tJ1oJmlaN9isHYESl2Hb9do=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uFkxHW8W8Da2cfF8kG0NMFIrcTIgznYKA95PaPi/VlyXLxleLx3
 /fDPB5U1FVQZRfp6kDHNTwaVhOqMVgaIOiatGyrgUQOlCCHVCLEGaX4/kaXjSpAe2U/BYYMYKjA
 DhBfuW+vCS98tXgjXnmwl+yzWSMNuh/Wbf5YZP84A
X-Gm-Gg: AZFdTZd2MoJtEBAid9jGLmBfjH5yyUqL0wcQYN/1s9K8DKrzWTWKSxMNWcOb3mbd5gD
 BwnAesCZn+Zf1guXIFBkkGduxLPMEroudEcQsx1UzfwOmMoi8ToIzzONCLRZ7oh+cbYmiSX8caD
 kqKvptmM7oGier+GOb8a25/kglQjVRIbE1f9f9acvUCqbdB2ayOaWOJ+YheQGZh3RVghHfbW3jW
 3QdnthByOzuDIMgmhaOnhXYAMRBwJZNqGWyaI3Ro215yQRptOe8QQplOD/RYBy7KExZ1Pn6OWFP
 K5ccSjy1Na3oJrvyVS2ElXGQ4jCGMklFCppWxc4pmtczaFCPq4/WAcy9UCQ/8abAuiGIRS3Rv46
 D/nxKbLoJN/YepflSE9KFVqS+Htdv1QWGQY7uMTRfvmL4clh0Isy8RYKNb/LQUXV5ItzFcKGID9
 h1t8RpBt1hQA==
X-Received: by 2002:a05:622a:1b92:b0:55d:1944:a2ab with SMTP id
 d75a77b69052e-560685af264mr1856461cf.49.1797621443359; Fri, 18 Dec 2026
 11:17:23 -0800 (PST)
Received: from 913411032810 named unknown by gmailapi.google.com with
 HTTPREST; Fri, 18 Dec 2026 11:17:22 -0800
In-Reply-To: <20261218-vkms-all-config-v8-24-009c1c59b71a@bootlin.com>
References: <20261218-vkms-all-config-v8-0-009c1c59b71a@bootlin.com>
 <20261218-vkms-all-config-v8-24-009c1c59b71a@bootlin.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: Mark Yacoub <markyacoub@google.com>
Date: Fri, 18 Dec 2026 11:17:22 -0800
X-Gm-Features: Aa3M54o7EqFezveotw_9yq6lcTUKjGDVq2GQNm35BgmPVUm0obl6c3UIf3aqP3A
Message-ID: <CAC0gqY7CvUKhr0ZF+OsnmWeZvgs5jcWB=4MFXrs7UNdBb9Qj-A@mail.gmail.com>
Subject: Re: [PATCH v8 24/42] drm/vkms: Introduce configfs for plane format
To: Louis Chauvet <louis.chauvet@bootlin.com>
Cc: Haneen Mohammed <hamohammed.sa@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Melissa Wen <melissa.srw@gmail.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, 
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 jose.exposito89@gmail.com, 
 Jonathan Corbet <corbet@lwn.net>, Oarora Etimis <oaroraetimis@gmail.com>, 
 Harry Wentland <harry.wentland@amd.com>, Lucas De Marchi <demarchi@kernel.org>,
 =?UTF-8?B?VmlsbGUgU3lyasOkbMOk?= <ville.syrjala@linux.intel.com>, 
 Randy Dunlap <rdunlap@infradead.org>,
 Nick Desaulniers <ndesaulniers@google.com>, 
 Shuah Khan <skhan@linuxfoundation.org>, Miguel Ojeda <ojeda@kernel.org>, 
 Nathan Chancellor <nathan@kernel.org>,
 Nick Desaulniers <nick.desaulniers+lkml@gmail.com>, 
 Bill Wendling <morbo@google.com>, Justin Stitt <justinstitt@google.com>, 
 Luca Ceresoli <luca.ceresoli@bootlin.com>,
 Kory Maincent <kory.maincent@bootlin.com>, 
 sebastian.wick@redhat.com, victoria@system76.com, 
 thomas.petazzoni@bootlin.com, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, linux-doc@vger.kernel.org, 
 Simona Vetter <simona.vetter@ffwll.ch>, llvm@lists.linux.dev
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
X-Spam-Status: No, score=-13.5 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_IN_DEF_DKIM_WL
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Louis,

On Fri, Dec 18, 2026 at 19:28:13 +0100 Louis Chauvet
<louis.chauvet@bootlin.com> wrote:
> +	count = strlen(strim((char *)page));

strim() strips leading spaces by returning a shifted pointer without moving
characters to `page[0]`. Discarding the returned pointer here leaves
`page[0]` pointing at leading whitespace, so inputs like `" +AR24\n"`
fail with -EINVAL. Casting away `const` also mutates the ConfigFS buffer in
place; using `skip_spaces(page)` and trimming trailing whitespace from the
length avoids both issues cleanly.

Two smaller points:
- plane_supported_formats_show() calls `strlen(page)` + `strncat()` on
  every loop iteration; tracking a running offset with `scnprintf()`
  avoids the quadratic scan.
- Writing `-XXXX` with an invalid fourcc silently succeeds while `+XXXX`
  returns -EINVAL; either reject unknown formats on `-` too, or document
  that `-` is idempotent.

Note for Android Cuttlefish: our userspace tooling currently writes
`"ARGB8888"` / `"AR24,AB24,XR24,XB24,RG16"` in one write, which we will
update on our side to `"-*"` + individual `"+XXXX"` writes to match this
ABI.

Nit: it would help `configfs-vkms` to mention that 2-character fourccs
such as `R8` are space-padded on read-back (`"R8  "`).

Thanks,
Mark
