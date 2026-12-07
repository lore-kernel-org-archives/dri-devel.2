Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9554606A689
	for <dri-devel@archiver.kernel.org>; Mon,  7 Dec 2026 20:54:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OlbLcMOM
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 151F610E092;
	Mon,  7 Dec 2026 20:54:01 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id F337510E092;
 Mon,  7 Dec 2026 20:53:54 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 948BF402CD;
 Mon,  7 Dec 2026 20:53:54 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4C3D31F0093B;
 Mon,  7 Dec 2026 20:53:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796676834;
 bh=hXq0vxCeIN9pL1S0v6CADzbWioBeM1NWRdO4T6/hyuo=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=OlbLcMOMDfIYoW6lx7hUFGewI1wTSusLXfHVW0XbtjCsUrCxnJWNfJ1vUOy0hFSZW
 l41T+cy3/OTX6jRC3otZyAOdn2x1TrFsGldwchP8rjQEWydkoDJgFi20HHlBDwK+qS
 xDGIFI1yuRzuClIeIefmulN2OeL7UmREaEnYBlbdhCoaaAIBLVPX+o54ZSWGxGKJfb
 WiqnesrEI5k6tWHexnDvlzqvdiKaJXecjIawnOWDEO44fNg1Ca2Pqy+Qf9zAlHCC13
 vgiWqjWFQWycVBO8IyUmpJB08VPUB7kylDI3gOtPnao0OgP3fBv7/0nJEXBFmYCQAA
 vAB1NUQ9QMJ3w==
From: Sasha Levin <sashal@kernel.org>
To: Mark Brown <broonie@kernel.org>
Cc: Maxime Ripard <mripard@kernel.org>,
 Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
 Rob Clark <robdclark@gmail.com>, Sean Paul <seanpaul@chromium.org>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 freedreno@lists.freedesktop.org,
 Linux Kernel Mailing List <linux-kernel@vger.kernel.org>,
 Linux Next Mailing List <linux-next@vger.kernel.org>
Subject: Re: linux-next: build failure after merge of the drm-msm tree
Date: Mon,  7 Dec 2026 15:53:51 -0500
Message-ID: <20261207205351.925398-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <axbbCNgsoaf8zFof@sirena.org.uk>
References: <axbbCNgsoaf8zFof@sirena.org.uk>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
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

On Mon, Dec 07, 2026 at 04:12:56PM +0000, Mark Brown wrote:
>  	ret = drm_mode_config_create_initial_state(ddev);
>  	if (ret)
> -		goto err_msm_uninit;
> +		goto err_destroy_event_threads;

This leaves the irq installed. We're past msm_irq_install() here, and
since cb59a53567c8 ("drm/msm: unwind msm_drm_kms_init() on failure")
msm_drm_init() no longer calls msm_drm_kms_uninit() when this fails.

I think it needs this on top (compile tested only), and the same when
drm-msm gets merged into drm:

Signed-off-by: Sasha Levin <sashal@kernel.org>

diff --git a/drivers/gpu/drm/msm/msm_kms.c b/drivers/gpu/drm/msm/msm_kms.c
index 9fa770db7a480..d2e6b97e423df 100644
--- a/drivers/gpu/drm/msm/msm_kms.c
+++ b/drivers/gpu/drm/msm/msm_kms.c
@@ -329,12 +329,16 @@ int msm_drm_kms_init(struct device *dev, const struct drm_driver *drv)
 
 	ret = drm_mode_config_create_initial_state(ddev);
 	if (ret)
-		goto err_destroy_event_threads;
+		goto err_uninstall_irq;
 
 	msm_mmu_set_fault_handler(to_msm_vm(kms->vm)->mmu, kms, msm_kms_fault_handler);
 
 	return 0;
 
+err_uninstall_irq:
+	pm_runtime_get_sync(dev);
+	msm_irq_uninstall(ddev);
+	pm_runtime_put_sync(dev);
 err_destroy_event_threads:
 	msm_drm_kms_destroy_event_threads(kms);
 	msm_disp_snapshot_destroy(ddev);

-- 
Thanks,
Sasha
