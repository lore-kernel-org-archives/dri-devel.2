Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D67C606A322
	for <dri-devel@archiver.kernel.org>; Fri,  4 Dec 2026 11:26:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=kV4hfs3N
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3892A10E1F5;
	Fri,  4 Dec 2026 11:26:49 +0000 (UTC)
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
 by gabe.freedesktop.org (Postfix) with ESMTP id 0030D112EFA
 for <dri-devel@lists.freedesktop.org>; Fri,  4 Dec 2026 11:26:42 +0000 (UTC)
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
 by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id C2B3614BF;
 Fri,  4 Dec 2026 03:26:39 -0800 (PST)
Received: from [10.0.128.193] (e122027.cambridge.arm.com [10.0.128.193])
 by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 9032B3F632;
 Fri,  4 Dec 2026 03:26:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
 t=1796383602; bh=THwWKcQceXFRVUAuklR4X7qoQ4pVOODi0RQb6Qcy4KU=;
 h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
 b=kV4hfs3NJfisAG88ypPC/i46Pf+/NkP547mHZK18aQJko5vYfJfkA0p8CJ+sUbuhK
 bXfdUlWNJwrSOI7Kuur2fFddpfnXjpgOXNU0KrjDodr/VTHNCm8wwq+pKjNWm7IYxm
 IPBjjYT42CihEtIHRnFgwBQw2IcyYr5qXI1EsP7k=
Message-ID: <9d2bf68d-5855-457c-bd61-fc8e72d4c7fe@arm.com>
Date: Fri, 4 Dec 2026 11:26:36 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] drm/panfrost: Unmask the interrupts of a re-enabled
 address space
To: aiyengar1990@gmail.com, Boris Brezillon <boris.brezillon@collabora.com>,
 Rob Herring <robh@kernel.org>, =?UTF-8?Q?Adri=C3=A1n_Larumbe?=
 <adrian.larumbe@collabora.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Cc: dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org
References: <20261121-panfrost-mmu-as-mask-v1-1-13ffb84d5562@gmail.com>
From: Steven Price <steven.price@arm.com>
Content-Language: en-GB
In-Reply-To: <20261121-panfrost-mmu-as-mask-v1-1-13ffb84d5562@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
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
X-Spam-Status: No, score=-15.3 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 21/11/2026 19:05, Arun Iyengar via B4 Relay wrote:
> From: Arun Iyengar <aiyengar1990@gmail.com>
> 
> Sashiko reported this in a review of an unrelated patch.
> 
> After an unhandled fault the AS is in as_faulty_mask and its interrupts
> are masked. panfrost_mmu_as_get() re-enables the AS but writes
> MMU_INT_MASK before it clears the AS from as_faulty_mask, so the
> interrupts stay masked and the next fault on the AS hangs the job until
> the scheduler timeout. Clear the bit first.
> 
> Fixes: ed7a34c57def ("drm/panfrost: Disable the AS on unhandled page faults")
> Reported-by: Sashiko <sashiko-bot@kernel.org>
> Closes: https://lore.kernel.org/all/20260811215454.A1C8D1F000E9@smtp.kernel.org/
> Cc: stable@vger.kernel.org
> Signed-off-by: Arun Iyengar <aiyengar1990@gmail.com>

Reviewed-by: Steven Price <steven.price@arm.com>

> ---
> Tested on a Mali-G31 (H616), 7.3.5 with 8a597d099b8b and e9672bf9382f:
> a heap fault after an unhandled fault got no MMU interrupt and the job
> timed out; with this patch as the only change it is handled at once.
> 
> Claude (Anthropic) wrote the patch and the commit message; I reviewed
> them and tested as above.
> ---
>  drivers/gpu/drm/panfrost/panfrost_mmu.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/drivers/gpu/drm/panfrost/panfrost_mmu.c b/drivers/gpu/drm/panfrost/panfrost_mmu.c
> index faa62643c..98d52aca4 100644
> --- a/drivers/gpu/drm/panfrost/panfrost_mmu.c
> +++ b/drivers/gpu/drm/panfrost/panfrost_mmu.c
> @@ -283,9 +283,9 @@ int panfrost_mmu_as_get(struct panfrost_device *pfdev, struct panfrost_mmu *mmu)
>  			 * disabled. We need to re-enable the MMU after
>  			 * clearing+unmasking the AS interrupts.
>  			 */
> +			pfdev->as_faulty_mask &= ~mask;
>  			mmu_write(pfdev, MMU_INT_CLEAR, mask);
>  			mmu_write(pfdev, MMU_INT_MASK, ~pfdev->as_faulty_mask);
> -			pfdev->as_faulty_mask &= ~mask;
>  			panfrost_mmu_enable(pfdev, mmu);
>  		}
>  
> 
> ---
> base-commit: c408466a4dfaee4b12587e926c5b85e68c8b3c40
> change-id: 20261121-panfrost-mmu-as-mask-f5e7ba0994b9
> 
> Best regards,
> --  
> Arun Iyengar <aiyengar1990@gmail.com>
> 
> 

