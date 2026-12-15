Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6204E606A31D
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 23:51:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=zohomail header.b=ZDcMEsk2
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C627B1123B2;
	Tue, 15 Dec 2026 23:51:03 +0000 (UTC)
Received: from sender6-op-o11.zoho.com (sender6-op-o11.zoho.com
 [165.173.180.11])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 530B91123B2
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 23:50:57 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; t=1797378650; cv=none; 
 d=zohomail.com; s=zohoarc; 
 b=CvZ4tKcXoXF71VFzEKpUcgKVKcVAK1Y9v5YSoKZvEfDiytNxLYVnFtWZhfUMPPqFT8JxhuXs4a0srPTOuxLyG5noeEaGrS83HB9C9SPZFtxY0bpDKMBw9jXszShnzW6o3lOd0XXeGaueB2iKJJ9z+etjLO3CtXpHNRy1P7gbMlU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com;
 s=zohoarc; t=1797378650;
 h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To;
 bh=EXWZOED6g4+1v32csXgS5HO3P4Dv/gJe0pDLQCwDKQI=; 
 b=MGgEepdp45exLj54D/l7nJG6WiM8FknDPX2uT/alyBNuke9m3Re4c73SGxgajTe/BZqBQ8aWBsBsgEbgdbAoc3CGmQcywJF3yUYOUZICoHvaU4zN9XOLZbBCYcBSKEy7Nu9H8BdM4ColF8eSifiPIpt+JYl/hu96iYQLgfE1Sbg=
ARC-Authentication-Results: i=1; mx.zohomail.com;
 dkim=pass  header.i=collabora.com;
 spf=pass  smtp.mailfrom=adrian.larumbe@collabora.com;
 dmarc=pass header.from=<adrian.larumbe@collabora.com>
DKIM-Signature: a=rsa-sha256;
 b=ZDcMEsk2UdZqzJEjL0ze80x7XRNPGV96SMpZAL4thThZ+1YbjbesS+i1ukti77/iQQ6FSh9S858Jt9DU/w1aRwkBEH+icGAPfXn8y4391IHz6YzjHGwbnncY88zf8+CXL4V2DJpSgR2Zc9faf0lZra92ERFtGWwJVqcDfz12qZc=;
 c=relaxed/relaxed; s=zohomail; d=collabora.com; v=1;
 bh=EXWZOED6g4+1v32csXgS5HO3P4Dv/gJe0pDLQCwDKQI=;
 h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1797378648309179.97032689720538; 
 Tue, 15 Dec 2026 15:50:48 -0800 (PST)
Date: Tue, 15 Dec 2026 23:50:43 +0000
From: =?utf-8?Q?Adri=C3=A1n?= Larumbe <adrian.larumbe@collabora.com>
To: bobmcd@tuta.io
Cc: Boris Brezillon <boris.brezillon@collabora.com>, 
 Rob Herring <robh@kernel.org>, Steven Price <steven.price@arm.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, 
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>, 
 Simona Vetter <simona@ffwll.ch>, dri-devel@lists.freedesktop.org
Subject: Re: [PATCH] drm/panfrost: fix kernel-doc of the shrinker init/fini
 functions
Message-ID: <ayHSSaoE5tFpP_sf@sobremesa>
References: <20261203-fix-h2-panfrost-shrinker-doc-v1-1-7a54a0986f4b@tuta.io>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261203-fix-h2-panfrost-shrinker-doc-v1-1-7a54a0986f4b@tuta.io>
X-Zoho-Virus-Status: 1
X-Zoho-AV-Stamp: zmail-av-0.2.28.1.5.5/297.355.45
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
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Reviewed-by: Adrián Larumbe <adrian.larumbe@collabora.com>

On 03.12.2026 01:21, bob via B4 Relay wrote:
> From: bob <bobmcd@tuta.io>
> 
> Commit 80c4ff19d938 ("drm/panfrost: Move shrinker initialization and
> unplug one level down") changed panfrost_gem_shrinker_init() and
> panfrost_gem_shrinker_cleanup() to take a struct panfrost_device *pfdev
> instead of a struct drm_device *dev, and renamed the latter to
> panfrost_gem_shrinker_fini(). It left the kernel-doc comments behind, so
> scripts/kernel-doc warns:
> 
>   function parameter 'pfdev' not described in 'panfrost_gem_shrinker_init'
>   Excess function parameter 'dev' description in
>     'panfrost_gem_shrinker_init'
>   function parameter 'pfdev' not described in 'panfrost_gem_shrinker_fini'
>   expecting prototype for panfrost_gem_shrinker_cleanup(). Prototype was
>     for panfrost_gem_shrinker_fini() instead
> 
> Document @pfdev instead of @dev in both comments and use the current
> function name in the second one. While at it, add the Return: section
> that "scripts/kernel-doc -Wall" asks for on panfrost_gem_shrinker_init().
> 
> Documentation only, no functional change.
> 
> This issue was found with scripts/kernel-doc by an AI coding assistant
> (Claude Opus 5.5), which also drafted this patch. It has been checked
> with scripts/kernel-doc -none -Wall (no warnings remain for the file),
> and compile-tested with W=1 and smatch on x86_64 allmodconfig without
> new warnings. Not runtime-tested (documentation-only change).
> 
> Fixes: 80c4ff19d938 ("drm/panfrost: Move shrinker initialization and unplug one level down")
> Signed-off-by: bob <bobmcd@tuta.io>
> ---
> drm/panfrost: fix kernel-doc of the shrinker init/fini functions
> ---
>  drivers/gpu/drm/panfrost/panfrost_gem_shrinker.c | 8 +++++---
>  1 file changed, 5 insertions(+), 3 deletions(-)
> 
> diff --git a/drivers/gpu/drm/panfrost/panfrost_gem_shrinker.c b/drivers/gpu/drm/panfrost/panfrost_gem_shrinker.c
> index 72cd7a165e6d..6766ee985033 100644
> --- a/drivers/gpu/drm/panfrost/panfrost_gem_shrinker.c
> +++ b/drivers/gpu/drm/panfrost/panfrost_gem_shrinker.c
> @@ -91,9 +91,11 @@ panfrost_gem_shrinker_scan(struct shrinker *shrinker, struct shrink_control *sc)
>  
>  /**
>   * panfrost_gem_shrinker_init - Initialize panfrost shrinker
> - * @dev: DRM device
> + * @pfdev: Panfrost device
>   *
>   * This function registers and sets up the panfrost shrinker.
> + *
> + * Return: 0 on success, -ENOMEM if the shrinker could not be allocated.
>   */
>  int panfrost_gem_shrinker_init(struct panfrost_device *pfdev)
>  {
> @@ -114,8 +116,8 @@ int panfrost_gem_shrinker_init(struct panfrost_device *pfdev)
>  }
>  
>  /**
> - * panfrost_gem_shrinker_cleanup - Clean up panfrost shrinker
> - * @dev: DRM device
> + * panfrost_gem_shrinker_fini - Clean up panfrost shrinker
> + * @pfdev: Panfrost device
>   *
>   * This function unregisters the panfrost shrinker.
>   */
> 
> ---
> base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
> change-id: 20261203-fix-h2-panfrost-shrinker-doc-724cd1a7f2c1
> 
> Best regards,
> --  
> bob <bobmcd@tuta.io>

Adrian Larumbe
