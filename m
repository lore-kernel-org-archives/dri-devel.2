Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30ACF606A326
	for <dri-devel@archiver.kernel.org>; Mon,  7 Dec 2026 16:37:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MBIQNv02
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 937A510F4C2;
	Mon,  7 Dec 2026 16:37:21 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C4A2310E09C;
 Mon,  7 Dec 2026 16:37:15 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 69DE34243A;
 Mon,  7 Dec 2026 16:37:15 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2AD531F00A14;
 Mon,  7 Dec 2026 16:37:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796661435;
 bh=RwVEJpvIvRW32KFdi0E3azUicpvpGGMAprMZneejoaA=;
 h=From:Subject:Date:To:Cc;
 b=MBIQNv02dn8FlxmjgC9cH64Dgrp9MMJKopKRIDa1dB9e+zhiC+pfQ6pFvqmFP4b0j
 OYU8Ff8MVfLFld5xzMUrIOn0vUfv+DtIwEw57gwHvR5oPKCif1/4Nln0PTfNsF008M
 fPIX1a6VH3nLPqCI8wicdQStOetfmVUcQOzMiWY1+aP7vQq1jQly1kXxvtuV+7bWpA
 kqd/eU3v+7ORMG9WUG59fy5o3oCc0bMZLcejGm7dPdqptjNg3s1eNfinrobkyFwgCX
 zHgsWlHQXHJ2Wzn5Dt9DkeQ+rGTTDqFxpnO/MDrGiowfpd68Ngx0EDp6G2ULrwx2+b
 AqlieqLBD3mrw==
From: Konrad Dybcio <konradybcio@kernel.org>
Subject: [PATCH 0/2] PSR hack for X13s
Date: Mon, 07 Dec 2026 17:37:07 +0100
Message-Id: <20261207-topic-psr-v1-0-e6381af51d34@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQ5AMBBA0avIrDVpZ6G4ilhQU8aCpoNIxN0Vy
 5f8/AuEIpNAnV0Q6WDhdUkweQZu6paRFA/JgBoLg9qqbQ3sVJCotEesrPGF1SWkPkTyfH6vpv0
 tez+T294B3PcDGT5qOW0AAAA=
X-Change-ID: 20261207-topic-psr-0f22971f6708
To: Rob Clark <robin.clark@oss.qualcomm.com>, 
 Dmitry Baryshkov <lumag@kernel.org>, 
 Abhinav Kumar <abhinav.kumar@linux.dev>, 
 Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>, 
 Marijn Suijten <marijn.suijten@somainline.org>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Paloma Arellano <quic_parellan@quicinc.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org, 
 freedreno@lists.freedesktop.org, 
 Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796661430; l=602;
 i=konrad.dybcio@oss.qualcomm.com; s=20230215; h=from:subject:message-id;
 bh=v9v1jUZq2wrt8V9FQbNsaSoyGTeV1U77rE7DLYSJK+M=;
 b=wQYt/xIpEmCLOrB+fkPIAHJl9yetJta9jtcwbhmRnDR/2ReijkZDvFecPts88uy1JoFKUSAsf
 bogBrWKtCg9DnSQUDQIwiQSrc97rdTmOrasjrBsASC5/fMZyJIcvLwH
X-Developer-Key: i=konrad.dybcio@oss.qualcomm.com; a=ed25519;
 pk=iclgkYvtl2w05SSXO5EjjSYlhFKsJ+5OSZBjOkQuEms=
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
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Patch 1 is a fix, patch 2 is more of a "please fix" ;)

Signed-off-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
---
Konrad Dybcio (2):
      drm/msm/dp: clear flush mode before setting it
      [HACK] drm/msm/dp: use UPDATE_SDP flush mode when PSR is enabled

 drivers/gpu/drm/msm/dp/dp_ctrl.c | 15 +++++++++++++--
 drivers/gpu/drm/msm/dp/dp_reg.h  |  4 ++--
 2 files changed, 15 insertions(+), 4 deletions(-)
---
base-commit: 29beb21c21ada7207692b2d69fc58dcd15dab6e9
change-id: 20261207-topic-psr-0f22971f6708

Best regards,
--  
Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

