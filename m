Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 918FD606D665
	for <dri-devel@archiver.kernel.org>; Tue, 29 Dec 2026 16:22:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aNgr8V5w
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0BB9010F30B;
	Tue, 29 Dec 2026 16:22:42 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2440B10F30B;
 Tue, 29 Dec 2026 16:22:36 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id BE8084041E;
 Tue, 29 Dec 2026 16:22:35 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1798561355;
 b=u7ew8cc504CwA8M0VaLoei6CRiDf3KWviq1yZ0v/Fv9+h/njSevawc0Ind/z2VwdG/x9
 fA1rcNLGBai94RJo7eyLgj/vwh6YbqotlWcpmFXesNZcAebB7C5Dwjo+WCXNsPbFlfE/S
 Ia//fvybzPDI6qCWyZF5qWfQFlcIxo+HqQBQYue9i4S3zSNXq936bOZnEF9r0veBW+SlY
 yTSaqhGGTrveEiaycT4sN0dOs39BajP2XgAnE3NPLc2fnLnrZrq+F/Q/HBrcHozlMjTjN
 lidmncSroV4LPkG7K7yKmLP8VXZv+KKwaK/kawHvG64jGb9dWxvqEWADrmHrc5eUCqA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1798561355;
 h=DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
 Content-Type:Content-Transfer-Encoding:MIME-Version:
 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To;
 bh=7i8fwV46hPRgfeTFp7eK+o9kiaZOGgm9Xlmx7KKee5s=;
 b=LWxF9HoaJTwCJMAiz7ecYSRjS/BC4wd8D+VcvhVcCkNYTcWG1YltkeNQg8dM0WWJZAyC
 aCgdIdAiWqjdtytZjsVxD0Ug3XySYBcFSOr3LkL28RAiRFMz6FBgkPHbYTkbh0XRj4Qxb
 ZRlBK9IVNXoFJ5iH8FETqwuLrsUZ5wn9cvTEtO2i9ElK+rRCaC2vLl7aBvvrczqUTaG2X
 0eRqagkDPv5f4q4si0yntcv5YzzFwljrUQ5Qol7qtkeYAr30iMPeTZycpxsSqu+8cdKAG
 6GWViN47M7kWtbyQA++UioEHGKx2QO7DvHpxzn41KZBr5t5q/qt3hMg2toAgeKjjFPg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 148A51F000DC;
 Tue, 29 Dec 2026 16:22:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798561355;
 bh=7i8fwV46hPRgfeTFp7eK+o9kiaZOGgm9Xlmx7KKee5s=;
 h=From:To:Cc:Subject:Date:Reply-To;
 b=aNgr8V5wt/j1YAhWd5RLer2czJqysy+xZW1KKlCfa1JZiuVgUcOQrXgwPCOlffAs9
 g2BRPy2J4072LIiq0Jlf6YNoEKG5dAswQwGRXOZRCEIFHWtDEPFFxlNGS0ajasd480
 EU2XNSbm9SUebuETeCI0X8xBL2oOaYbv3UAcs2soHRHgmPPLVR/HnzseU1BLDt+4+2
 k8eZz/5cAzZ7YG0w8Gd4xav8JYzDtRhmOZ0MvL2BBnsp0MhkDm3kEQ/TZE5gAbUiIC
 nfBmo1kFVCxQHNX/z+pcRiDrj2u/DQITp+5RqblinBS5G5Jd2gGALBhNjugWy3hktj
 3nvcLKfgOj+Ew==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 77CE95873D;
 Tue, 29 Dec 2026 16:22:34 +0000 (UTC)
From: Jialin Yang via B4 Relay <devnull+zeshimengxin71453.gmail.com@kernel.org>
To: Rob Clark <robin.clark@oss.qualcomm.com>, 
 Dmitry Baryshkov <lumag@kernel.org>, 
 Abhinav Kumar <abhinav.kumar@linux.dev>, 
 Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>, 
 Marijn Suijten <marijn.suijten@somainline.org>, 
 linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org
Cc: David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
 Jialin Yang <zeshimengxin71453@gmail.com>
Subject: [PATCH 0/2] drm/msm/dpu: fix CTM S31.32 conversion and PCC transpose
Date: Wed, 30 Dec 2026 00:22:33 +0800
Message-Id: <20261229-dpu-ctm-pcc-fix-v1-0-87a29ea6a672@gmail.com>
X-Mailer: b4 0.16.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798561353; l=1057;
 i=zeshimengxin71453@gmail.com; s=20261218; h=from:subject:message-id;
 bh=QjS3JekafcuyWMtqpXoFzIq3nn4GQ0Wm+SomjGuI1v4=;
 b=3reHpxAUEeS3IBpxCyu5QFiVVtTqi2CQA7B9BVUhHb3WFAuzTJ2Zw2vDTfKn7cMhNdBP2giET
 dp1nyGNqxSkCS1ybB2lD2RjyMhBohy/3T4QsU7u9EjhgI04Sq/M2962
X-Developer-Key: i=zeshimengxin71453@gmail.com; a=ed25519;
 pk=xGA/zC6CKBm/ULj4hGbl9eLGeKlmdx5kfHaEtEOCjVI=
X-Endpoint-Received: by B4 Relay for zeshimengxin71453@gmail.com/20261218
 with auth_id=1923
X-Original-From: Jialin Yang <zeshimengxin71453@gmail.com>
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
Reply-To: zeshimengxin71453@gmail.com
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-13.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,FREEMAIL_REPLYTO_END_DIGIT,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This two-patch series fixes two independent bugs in DPU CRTC CTM-to-PCC
programming in _dpu_crtc_get_pcc_coeff():

1. CONVERT_S3_15() masked off BIT_ULL(63) without negating negative
   struct drm_color_ctm entries, turning negative off-diagonal color
   matrix coefficients positive. Replace it with a helper calling
   drm_color_ctm_s31_32_to_qm_n(val, 3, 15).

2. _dpu_crtc_get_pcc_coeff() populated struct dpu_hw_pcc_cfg transposed
   relative to dpu_setup_dspp_pcc() (which maps cfg->r.{r,g,b} to the
   red output row registers PCC_RED_{R,G,B}_OFF).

Both bugs were encountered on Xiaomi Mi Pad 5 Pro (SM8250) when applying
a 3x3 color matrix with negative off-diagonal coefficients, and hardware
testing with both fixes restored accurate output colors.

Jialin Yang (2):
  drm/msm/dpu: convert CTM S31.32 sign-magnitude to Q3.15
  drm/msm/dpu: fix transposed PCC matrix in _dpu_crtc_get_pcc_coeff()

 drivers/gpu/drm/msm/disp/dpu1/dpu_crtc.c | 29 ++++++++++++++++-------------
 1 file changed, 16 insertions(+), 13 deletions(-)


