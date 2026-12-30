Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90ECB606A31F
	for <dri-devel@archiver.kernel.org>; Sat,  2 Jan 2027 10:51:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=OAIr6wdz
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A458610EB0B;
	Sat,  2 Jan 2027 10:50:55 +0000 (UTC)
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com
 [209.85.221.51])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3395910E00F
 for <dri-devel@lists.freedesktop.org>; Wed, 30 Dec 2026 12:50:29 +0000 (UTC)
Received: by mail-wr1-f51.google.com with SMTP id
 ffacd0b85a97d-4f16c8604f0so1494897f8f.2
 for <dri-devel@lists.freedesktop.org>; Wed, 30 Dec 2026 04:50:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=pereq.eu; s=google; t=1798635027; x=1799239827; darn=lists.freedesktop.org; 
 h=content-disposition:content-type:mime-version:message-id:subject:cc
 :to:from:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=5ON0T8NfGZoeu1Tb6fw49K8o2WbRLbhCtNLB+g9CpZc=;
 b=OAIr6wdzdbvaYf3ZAiPbYpLppLUKFNak2yF3RmQb1vN7AFazoohKJZAK6ZdMEf3B5T
 o+mzj0ZI3DYND9lzfptjfYC0Bt45nCrtmNmlErrI9Dkn9iMDrtqMrDmTAbIMv3pcjsC1
 VqJSoqYdH5W/iXRhfyW/2hrYK8om6Y0BLJu/ZByhS2e3zNZpb1baL8grOc2+aPTzYko2
 IOgV8D5kVBTQer0nMjgX2ay6UA+euwoJ9IJpKwUOBgAHrtlpkcYKv8hzRVJ/unwziPe/
 6htiqHwy3B5KOZKEcgE1fkfVXVx0KB4g4mRytThILHvq4aIywBZLn3eKxoT7QFvhBToW
 p7MA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798635027; x=1799239827;
 h=content-disposition:content-type:mime-version:message-id:subject:cc
 :to:from:date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=5ON0T8NfGZoeu1Tb6fw49K8o2WbRLbhCtNLB+g9CpZc=;
 b=idWNvPN3GQh6EmiviN1DGmjiBXv2ZEnt+8x3+y3t7IVakw/bpG9NZgjnC1+kx5AwRt
 cRld8Vj/zeiB7gUBYAG4w02qsM97JNNIrpF6CzIjTa1+UcNTdb54GSZvdW8gbEyLwH5/
 HZ5GAETE+TwML4N1AjE/xT8d5hZ7p7G+ZEsN4thPRjLFcBLhl2OnInf/v/6P8YGU/4hv
 TIi3UNIhtiuDP1wlJLwezLAFTvzCjguBO5QFI9sGzj+W/oW0bC5znXjZBpnVbCUFBH12
 asGn9/ar3kOTjl90b+tv6PKya1sehEjFKv5D8VbFtoXlckso3vOS+8zH6cs0SmUkJx8e
 12yg==
X-Forwarded-Encrypted: i=1;
 AL+hErFeujkV5bbERzEy36w0jZ5zYXaFtEMWZ8aXXFGDft6reuTiBzZNmpCUPiOIyt+RX0/S4DF1lk1Va8Q=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uFXeGsnh91d+winWD3F1d6hOCDxN7L5VzBJmZ9Qx36Ou2d9NuJe
 qZ0bohS9mVSDadelRWNuUKrUiiDuHI4Qcp0qswkxTkHRNHSZ85zGHF8s98PiHaF0gYB/bSG7DWU
 OqP/NxwE=
X-Gm-Gg: AZFdTZcVkAtGS01vT+Snw6Y1lQvGZ16kArJVLZjaAdFWOzTBce8t2LL++6okq/A38qK
 sUel1zhCOVjItQfpy0wD4tVNbFS4bTVxgFhkWZw43DYFdGFR2rQMCbUm7Ruzpdk3Vjne1zDlFiv
 0rFZxXQbjiyHqNNodWrAxJv6uD4aDn5BzIuJf8ae3oC0I+Kx8lf4bF2Y3QqaK5oeiOS2OyBquHr
 p8zDdK7hUPKgj9kGqMidbn2pZ8MLDd1FBcHNe6ZbZq8SHonpLnvhpdFirzu3lPymovNYm2BV1lV
 G15IZv9EGdGZn1Jjr5CFyWCtyagApongebDnzjn4afmZJzBfbrMI+qxBEZB0i6QnFhIWf+XDUmo
 x23dzPUT6xtpuVOIclli73U326pBxqIY0cIjarJ5XlKrwZTO98Tt/YhCq819+XZ2+14yLgMdlIr
 aXgDp7tuUMy5TnVtsIYaAozZ4G3i40z6QVt6xR6lnIXLrQVDtsTk48jvDNLHD9fyY2SRLrMZ9TV
 qPo/Sr8FHWPH/1HGhoRtdKOceZXq2CdIGZBpM6LCS5CG9HUz9DqieUUzPLTBRl8MtUwXnF4B9nJ
 UAhyGfAkpP6o7jTujJhlO3hffj39n8ex171PoGUn
X-Received: by 2002:a05:600c:83c4:b0:4bb:b6a5:3747 with SMTP id
 5b1f17b1804b1-4bdcf8a0addmr382386185e9.18.1798635027357; 
 Wed, 30 Dec 2026 04:50:27 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:ce5e:9212:ea4b:f30])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdccbcc642sm541830495e9.0.2026.12.30.04.50.26
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 30 Dec 2026 04:50:26 -0800 (PST)
Date: Wed, 30 Dec 2026 15:50:23 +0300
From: Dan Carpenter <dan@pereq.eu>
To: Dmitry Baryshkov <lumag@kernel.org>
Cc: Rob Clark <robin.clark@oss.qualcomm.com>,
 Abhinav Kumar <abhinav.kumar@linux.dev>,
 Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
 Marijn Suijten <marijn.suijten@somainline.org>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 =?iso-8859-1?Q?C=E9dric?= Bellegarde <cedric.bellegarde@adishatz.org>,
 Stephen Boyd <swboyd@chromium.org>, linux-arm-msm@vger.kernel.org,
 dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org
Subject: [PATCH] drm/msm/dpu: don't dereference a NULL hw_intf in an error
 message
Message-ID: <azT-Dx4hLWl0yBEA@stanley.mountain>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
X-Mailman-Approved-At: Sat, 02 Jan 2027 10:47:58 +0000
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
X-Spam-Status: No, score=-15.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The DPU_ERROR_CMDENC() macro prints phys_enc->hw_intf->idx, but this
error path is for when ->hw_intf is NULL.  Use DPU_ERROR() instead.

dpu_encoder_setup_display() never creates a command mode encoder
without an INTF, so this can't happen at the moment, but if it did, the
error message would crash.

Fixes: edc8230af666 ("drm/msm/dpu: move INTF tearing checks to dpu_encoder_phys_cmd_init")
Signed-off-by: Dan Carpenter <dan@pereq.eu>
---
 drivers/gpu/drm/msm/disp/dpu1/dpu_encoder_phys_cmd.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/msm/disp/dpu1/dpu_encoder_phys_cmd.c b/drivers/gpu/drm/msm/disp/dpu1/dpu_encoder_phys_cmd.c
index 45079ee59cf67..e5735c6298868 100644
--- a/drivers/gpu/drm/msm/disp/dpu1/dpu_encoder_phys_cmd.c
+++ b/drivers/gpu/drm/msm/disp/dpu1/dpu_encoder_phys_cmd.c
@@ -762,7 +762,7 @@ struct dpu_encoder_phys *dpu_encoder_phys_cmd_init(struct drm_device *dev,
 	cmd_enc->stream_sel = 0;
 
 	if (!phys_enc->hw_intf) {
-		DPU_ERROR_CMDENC(cmd_enc, "no INTF provided\n");
+		DPU_ERROR("no INTF provided\n");
 		return ERR_PTR(-EINVAL);
 	}
 
-- 
2.55.0

