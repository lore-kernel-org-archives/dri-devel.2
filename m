Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B735606A683
	for <dri-devel@archiver.kernel.org>; Thu, 31 Dec 2026 05:07:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gPvpADRz
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C4C1410EF34;
	Thu, 31 Dec 2026 05:06:57 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 262B610E187
 for <dri-devel@lists.freedesktop.org>; Thu, 31 Dec 2026 05:06:48 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id AB383431FA;
 Thu, 31 Dec 2026 05:06:47 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4F6D91F000DA;
 Thu, 31 Dec 2026 05:06:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798693607;
 bh=X2mO1ZCKyI4RZo7oX4hCJX8Kx78gPB6qxNEEmLeATzg=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=gPvpADRz7GfaAGpbWEZqXXI+4+uoHpMedI7tMyt3k8SpNjYrqVnjBjTromojO130R
 WJJbSKA6oiGnkqJFNDnsVqjUSrR9i1os7p/NNAjnPZDUmHxCjJq4grLfZgP0QHVBd9
 yO02AP/coQGnhk4hA9BNVDmstLZZpyA7MhsIwKMvwc5+t+EkugzPk7L/SgZSuBWzSD
 vSx8OeUMDgznDzEEeFRPGdo8nLr+94yOTCVZSgN/+MRccFV/GJy7SsKENb/HJpKRCe
 wm14JZWozjKrlIOvkenB8a8b2Kc+FMSUAYV7lFjQbGkW+/AgEunXvjor5Z6LA/ENNp
 uKPTm7c/PkuEw==
Message-ID: <sashiko-outbox-293601@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 01/10] drm/msm/adreno: Track zap shader state per GPU
To: "Akhil P Oommen" <akhilpo@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261231-nord-gpu-2-v1-1-e21650131973@oss.qualcomm.com>
References: <20261231-nord-gpu-2-v1-0-e21650131973@oss.qualcomm.com>
 <20261231-nord-gpu-2-v1-1-e21650131973@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 31 Dec 2026 05:06:46 +0000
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
Reply-To: sashiko-reviews@lists.linux.dev
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-11.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] drm/msm/adreno: a5xx_zap_shader_init() still uses static bool
  loaded
--

commit dd1002cf1ef912b4e16abb0591931ecbcf2bbe3d
Author: Shivam Rawat <shivrawa@qti.qualcomm.com>

drm/msm/adreno: Track zap shader state per GPU

This commit moves zap_available from a file-scope static into struct
adreno_gpu and moves zap_loaded from a function-local static in
a6xx_zap_shader_init() into struct a6xx_gpu so multiple GPU instances do
not share zap shader state.

> diff --git a/drivers/gpu/drm/msm/adreno/a6xx_gpu.h b/drivers/gpu/drm/msm/=
adreno/a6xx_gpu.h
> index 703120f49db57..817afe25f3ff0 100644
> --- a/drivers/gpu/drm/msm/adreno/a6xx_gpu.h
> +++ b/drivers/gpu/drm/msm/adreno/a6xx_gpu.h
> @@ -101,6 +101,7 @@ struct a6xx_gpu {
>  	unsigned int preempt_level;
>  	bool uses_gmem;
>  	bool skip_save_restore;
> +	bool zap_loaded;
> =20
>  	struct drm_gem_object *preempt_postamble_bo;
>  	void *preempt_postamble_ptr;

[Severity: Low]
Should zap_loaded live in struct adreno_gpu alongside zap_available so
a5xx_zap_shader_init() can use it too?

a5xx_zap_shader_init() still tracks loaded in a function-local static, so
unbind/rebind without module unload makes a fresh A5xx instance call
a5xx_zap_shader_resume() instead of adreno_zap_shader_load().  Putting
zap_loaded in struct adreno_gpu fixes both and avoids to_a6xx_gpu().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261231-nord-gpu-2=
-v1-0-e21650131973@oss.qualcomm.com?part=3D1
