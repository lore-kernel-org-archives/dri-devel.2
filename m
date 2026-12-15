Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15A3E606A322
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 15:45:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mrATZS6Q
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 70F60112070;
	Tue, 15 Dec 2026 15:45:09 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id DB790112074
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 15:45:02 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 245D062012;
 Tue, 15 Dec 2026 15:45:02 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 605981F01567;
 Tue, 15 Dec 2026 15:45:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797349502;
 bh=X2cIjGFkP0Fs5NO2qm7REN/yJPBHymwIRkicq9CKXKE=;
 h=Date:From:To:Subject:In-Reply-To:References:Cc;
 b=mrATZS6Q4CmRUJggb/bWWExKBJDZ/gIVAZgPKY0cPWsRCyJ+fIFKfc25OgiK12W/t
 HGdDPwt4NHdqRdRbO5fSohbhACEDT2AjsktZDVSUjCfuQKcReye0aeI5CIeXq52AOa
 kc6mu/DBaP20ZqT6BNkjkagEEbR90BHUshPLKpFRxrd1y8PbDmUPIytnaHoO7ICHDC
 Du3oJgW/kB+O1cM/Gzyubqq2/K9uMH7Tog+blb3WjJmuu9mCNb+lUzZhOEn076vXgM
 FJcehuXj9f93dgMJJKaffjw3Qf9IA9H7pdKXYQyIVYPZ3MM6lNSYuwwZuZixpesLDM
 QU2z8WXcD4lfw==
Message-ID: <3dc1670c00575c09a47b8ed6e2a775b2@kernel.org>
Date: Tue, 15 Dec 2026 15:44:58 +0000
From: "Maxime Ripard" <mripard@kernel.org>
To: "Danilo Krummrich" <dakr@kernel.org>
Subject: Re: [PATCH drm-rerere] nightly.conf: add drm-misc for-linux-next
In-Reply-To: <20261212010057.3459102-1-dakr@kernel.org>
References: <20261212010057.3459102-1-dakr@kernel.org>
Cc: airlied@gmail.com, dri-devel@lists.freedesktop.org,
 maarten.lankhorst@linux.intel.com, mripard@kernel.org, simona@ffwll.ch,
 tzimmermann@suse.de, "Maxime Ripard" <mripard@kernel.org>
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
X-Spam-Status: No, score=-12.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

On Sat, 12 Dec 2026 01:59:32 +0100, Danilo Krummrich wrote:
> Add drm-misc's for-linux-next branch after all -next-fixes inputs so the
> unified drm-for-linux-next follows the tree's own branch selection.
> 
> The regular drm-misc-next entry is merged after the linux-next
> checkpoint.  An explicit for-linux-next entry is therefore needed to
> 
> [ ... ]

Acked-by: Maxime Ripard <mripard@kernel.org>

Thanks!
Maxime
