Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8C49606A31A
	for <dri-devel@archiver.kernel.org>; Tue,  1 Dec 2026 07:59:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SVex575M
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C086C10F504;
	Tue,  1 Dec 2026 07:59:47 +0000 (UTC)
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com
 [209.85.128.45])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D1FD710F072
 for <dri-devel@lists.freedesktop.org>; Mon, 30 Nov 2026 19:41:21 +0000 (UTC)
Received: by mail-wm1-f45.google.com with SMTP id
 5b1f17b1804b1-4bba5e17cbeso51346635e9.1
 for <dri-devel@lists.freedesktop.org>; Mon, 30 Nov 2026 11:41:21 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796067680; cv=none;
 d=google.com; s=arc-20260327;
 b=aWMUf3HPs92mnubUWfTNza5yk7fYd+U3vxt/Yxf/0mngPBvx2ATPVVJzKewH3tVvW9
 YL781/Jqx88q+umtaa1nmVfQp/TscPZASoCvltA568xpiq2qMQcAYygeB5ug0Pr8qfbQ
 ZSqlYKbxM6IgQ7K0Gjnfe9o31MSwexTlUGWJGy+uNf8hwX3LhjM2zXYJilRBlVIaCy5W
 ioIERuMhVaaEWZHtlZzbl4YI6KsUgy7AFyH3WBehUFHr2UbK4J6w+dvgTm1tZO7FGOZH
 rCfslCDpmCaA85M3aDfVQK7EFP1EucWlw4AKq7dJinZb+B0HB23YkC4rawXSlTnrXGXz
 svkg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:dkim-signature;
 bh=VwLjkTwdOfLgUu62GciaJXgIR8vswrYaHjSieQsJkno=;
 fh=NlmN2RME6a7YT7xpO9yYIg8SKoo02oat9HVFzfLbhbo=;
 b=TwuEUuSmRx+jndA/Km9Voc4OKPwPlatjSJDZDaM7B2yy9ujedK/YOJpQa/CCvEDNgt
 Bs2AhvkcfSDXFBdZF4GMb8grS3Q78nlfR4gMsn7ciU79vpueFZqpleNKsYcbloqmL7bX
 NeZL4Ygd2TimTFG7ajF0YgWgr9neR0uQ+XLsnYxMEVbZuCLYrJx01LmYOp8c1pu5hm9g
 HlMpwIuHkYy8f08NTMBnSqZLLDBW4OX/DeVHXKQrEff0JNrN/gqCDFo8pKzl1hWWu/lb
 t4+9ToWzs3X6fawk4n4xAbO845MZMi5pRxhUvQcTWJIo4M+PnIgz0M6q3fPuD7eEzluv
 MKpw==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796067680; x=1796672480; darn=lists.freedesktop.org;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=VwLjkTwdOfLgUu62GciaJXgIR8vswrYaHjSieQsJkno=;
 b=SVex575MlsJs7wgz5KAiiok06U8D01MGnBvPaecWC6B83Gsk2Dj6mmfguyubt83phW
 IU5+RMzrGvSTiafkprBISk3PllNF/O9B2UN9LsEonxtpgysWvyiWYaoDrh2PQqMiRZjJ
 DDH3HGMCAT1GiWJdCm9+R+OJC507ypEx4WQ7U7JEzRPEA03dxgBXOXrGDSq51VwuZ0JG
 hyZSvJBSWNNCCiOgNXHetnBWw6MLmBZZoRQ86+J6acgrj0YgKRzzJgf8V8spR43uryPM
 LDpxsytuJn5itLsEu/2O4D0Jd38dY4GsL1saBp2w5GolQkjMim0/q3lkQv8IVxhGeXMA
 /pfQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796067680; x=1796672480;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=VwLjkTwdOfLgUu62GciaJXgIR8vswrYaHjSieQsJkno=;
 b=DLoXMc8nW0e1xwR8Y78A635SMeTOZjjWwVk91b/9B5r62iT9mYJCbOK2JQPX38WfpC
 X8e9Wxqhpdjz7Zt5GJzW8XO6AGzTUHBqlZLFrc2oeupFMn7TteObsS85LhtQan1fd1My
 4epYlh/4WZiMspoZgkB0T0FSqKdFsGTiBnhE7h5Qmeg1EUSgU9oCmRxQQB/8o2U78cKe
 dAa7COhgoLRHJkNyOXlPPa/Pkon0bur9vHxMczq0Rij5XJOkPfsy4eoLTHtETrZMk9Dy
 KqeQu5n26BIoZTJavrWBDTdBl+6xUgO3WnFKW5dsdVORwiNjD9zx3M5x/rrWGpRAPXSV
 uj9g==
X-Forwarded-Encrypted: i=1;
 AL+hErFGkyViKtOR5Q+8tEHwyHhYu6T1wvFUk2OCTXs6hfFH9WWA7Kbsp7peBDA1wAdpcBV62UQbstrWsY0=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z/QQRVAjX4DLl+AbNYk7YiqW46o/phBsP6pAMVUAGcRVkP7DGYE
 DfVNpR/UMAhgbUvPbObMkI87O2D8BF4w2mTmaWpJY9VFxpjgtOQsgWo1sHMGRxNkuIhkRuaBnJl
 SOz7yjs/igrwYzeF3llT6ucFjkcbQJxU=
X-Gm-Gg: AZFdTZc93esh/oisJbR8ElkO4AF7zUS/aQVeElqkzBhdi8WinoKEiNjLwBs90C6aLhv
 +nZFnLj8DhC+OGsv6k55VCT8GNbjogCAjc7eFU8XDCuUNhZuXyAALS55JNsytg68t90XgYkupJz
 8h/31clIH9VUxEIsYsE8QM5IgCvH3ts61UvgkP7pjcgkIGKHPs1h5EYypSgEskvNLgsVtAbIKNg
 AwAypVvOwzQJwHezfXpjBR1JUbMLKU84Yard2NUyF7kpOodSFDqm7mzTmkR3JNGxaHkX/DzZtmg
 BIrB+sl1uWhFUcxglVgte3xKqHDCQIy1L7zaqHcU2x1z4NUpZ2YQNhmrHAkJ7wEaH2vvMYJJVWr
 Syvxb53yyqiI7O0wEw7Z/pZxtkzl/OBIAfZfv
X-Received: by 2002:a05:600c:1d8c:b0:4a1:c5eb:b445 with SMTP id
 5b1f17b1804b1-4bb88820436mr711631665e9.35.1796067679885; Mon, 30 Nov 2026
 11:41:19 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261119-upstream-drm-msm-dpu-dsc-single-slice-v1-v1-1-4744ad5b9747@gmail.com>
 <4AC9B201-F638-4ABE-B7E5-ADBA91DBD997@somainline.org>
In-Reply-To: <4AC9B201-F638-4ABE-B7E5-ADBA91DBD997@somainline.org>
From: Alex <alex.andries.aa@gmail.com>
Date: Mon, 30 Nov 2026 20:41:08 +0100
X-Gm-Features: Aa3M54rTurDsdjRE3Yuv0BgnMSiNnlQPr8yRsj8qV8Iiz5hJU47yb4bb0hR_wiE
Message-ID: <CAJ=fs+THbsY=0V7MKhathsOhnncA0YZ6qw25Y0tujH08MzCKyA@mail.gmail.com>
Subject: Re: [PATCH] drm/msm/dpu: use single DSC encoder when slice_count is 1
To: Marijn Suijten <marijn.suijten@somainline.org>
Cc: =?UTF-8?Q?Alexandru_Andrie=C8=99_via_B4_Relay?=
 <devnull+alex.andries.aa.gmail.com@kernel.org>, 
 Rob Clark <robin.clark@oss.qualcomm.com>, Dmitry Baryshkov <lumag@kernel.org>, 
 Abhinav Kumar <abhinav.kumar@linux.dev>, Jessica Zhang <jesszhan0024@gmail.com>,
 Sean Paul <sean@poorly.run>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, 
 linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org, 
 freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
X-Mailman-Approved-At: Tue, 01 Dec 2026 07:59:46 +0000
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
X-Spam-Status: No, score=-2.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thanks for catching that, Marijn, and sorry for wrongfully attributing
the "Fixes" tag. I mailed a v2 of the patch, pointing to 7e9cc175b159
("drm/msm/disp/dpu1: Add support for DSC in topology") where
num_dsc = 2 was originally hardcoded regardless of slice_count.

https://lore.kernel.org/all/20261130-upstream-drm-msm-dpu-dsc-single-slice-v1-v2-1-0df82a030ab8@gmail.com/
