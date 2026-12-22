Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 867BA606A31A
	for <dri-devel@archiver.kernel.org>; Tue, 22 Dec 2026 17:47:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=triang3l.ru header.i=@triang3l.ru header.a=rsa-sha256 header.s=dkim header.b=ni5nEW4A
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E03E210E1E0;
	Tue, 22 Dec 2026 17:47:31 +0000 (UTC)
X-Greylist: delayed 524 seconds by postgrey-1.36 at gabe;
 Tue, 22 Dec 2026 17:47:25 UTC
Received: from smtp-out7.jino.ru (smtp-out7.jino.ru [81.177.141.182])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 66ECC10E4E2
 for <dri-devel@lists.freedesktop.org>; Tue, 22 Dec 2026 17:47:25 +0000 (UTC)
Received: from [10.220.194.114] (unknown [185.10.184.4])
 (Authenticated sender: ml@triang3l.ru)
 by smtp-out7.jino.ru (Postfix) with ESMTPSA id E75B4378029F
 for <dri-devel@lists.freedesktop.org>; Tue, 22 Dec 2026 20:38:38 +0300 (MSK)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=triang3l.ru; s=dkim;
 t=1797961119;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=xfzchjm3dSJUuefmrqoYT86iNAiGevPoYZjhi9l+1qE=;
 b=ni5nEW4A1Hsw9BVDUzakIxNfw6DdCHNHuIYia10jqPKjjCuBiSZ2x9OrqY8i3K9857yeKR
 RdXwheuLR949b7D1wYhVD2jiTj8NE4wRbQV6sY7oocdr/aoh4ydUEegQfnaVU11s1yCUMK
 cvV1uyI9p78TNE6h174lmP7OD0tElbVgBM/vx686LXnPy/qY9T+0ObqY7MTmjgvnmjZ1o2
 YXuA3WgV6dzPaY1QNGfGd/tawakSTAOygClgm1/wJANGdZn9b13Kyna2wOAE53WsL17lUQ
 p7fU0vIk8LM3kiJxidrNhAiMfW9UOv/xQ2TN9ksFMx7brLB3qEG6OFhgypav5A==
Message-ID: <d93c07a7-86c1-4b94-ace3-23df7e1efbda@triang3l.ru>
Date: Tue, 22 Dec 2026 20:38:38 +0300
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: dri-devel@lists.freedesktop.org
References: <20261215-kbug-l2846-2-v1-1-c5fb026c7e34@gmail.com>
Subject: Re: [PATCH] drm/radeon: Bound the IB size of non-VM command
 submissions
Content-Language: en-US
From: Vitaliy Triang3l Kuzmin <ml@triang3l.ru>
In-Reply-To: <20261215-kbug-l2846-2-v1-1-c5fb026c7e34@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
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
X-Spam-Status: No, score=-7.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Interesting, I was wondering why for submissions with virtual memory, there was any limit smaller than the maximum hardware size value of 4 MB minus 4 bytes (on R6xx+) at all, but I wasn't aware of the pool, that may explain it.

Would it be possible though to unify the constants in all places where this limit is involved - such as this calculation, the RADEON_IB_VM_MAX_SIZE constant, and the pool itself? I think it'd be much less confusing this way, and issues like what this patch is solving would be less trivial to cause in the future.

I'm curious though, why, while this patch proposes a limit of 1 MB (assuming that RADEON_IB_POOL_SIZE is 16), RADEON_IB_VM_MAX_SIZE is only 256 KB. Does allocation behave differently in this regard, and if not, can RADEON_IB_VM_MAX_SIZE be safely raised to 1 MB, or rather, is the limit supposed to be 256 KB in this patch too?

By the way, an important note about the value of the limit itself: please be careful not to accidentally make it too low.

For just one draw command, on R8xx/R9xx, just bindings of shader-readable textures and buffers alone may take up to 47 KB (14 dwords for each of the 4x160 VS/TCS/TES/GS + 176 FS + 32 VBO bindings), plus a few kilobytes needed for the rest of the configuration.

My Vulkan driver, which exposes as much of the binding space to the application as possible, currently submits up to 128 KB because of that. The widely deployed Mesa OpenGL driver (although it exposes much fewer textures as their bindings are combined with sampler states in OpenGL) submits up to 64 KB.

1 MB or even 256 KB sounds reasonable, but anything below 256 KB is pretty scary.

Still, is there anything non-trivial in the code that makes it impossible or costly to just raise the limit to the 4 MB minus 4 B that can be specified in the INDIRECT_BUFFER type-3 PM4 packet on R6xx+ (or the respective limits on older architectures)?
