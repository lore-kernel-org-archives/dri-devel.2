Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B807C606A31F
	for <dri-devel@archiver.kernel.org>; Fri,  1 Jan 2027 05:56:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LHxltcn8
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C49C610E162;
	Fri,  1 Jan 2027 05:56:11 +0000 (UTC)
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com
 [209.85.128.54])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 29FDE10E162
 for <dri-devel@lists.freedesktop.org>; Fri,  1 Jan 2027 05:56:06 +0000 (UTC)
Received: by mail-wm1-f54.google.com with SMTP id
 5b1f17b1804b1-4bf4c07bef1so2401915e9.3
 for <dri-devel@lists.freedesktop.org>; Thu, 31 Dec 2026 21:56:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798782964; x=1799387764; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-disposition:content-type
 :mime-version:references:in-reply-to:message-id:date:subject:cc:to
 :from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=+pzN2Yk/KdOexwmNjgbKvLKipUhXJ3fMehAaRgiPn/A=;
 b=LHxltcn85rMJ6vEi/+R8iCZgIN+k4a54BBmES/jrBUNPEc7wYLFMHRcXv5ihZDwvsA
 RIHLZ3lAakFmfijcUiHJbKUc4TZhQ0PYJLgxfeu3AJhCcSYFic/Z+l8LJFpcVzl9zG3u
 jSHx1SLoflzAtcydy33TNep9S/5HvqsqGHHFMmIQUkaU8GBPfFGBwUyFp7R/Vrw0AnKf
 guQLXSHK5+fu0ya7kTA3BAoQeCy6d6raUuY7/QJlLWLPX7VuHCQUjUT6yBdVASYv6ucU
 6CDKIwUi7UE9XIgOnhMcMXh9yaKX4i8VfdM6UwxKUMKDNJtbFEZMmjI2E6AUpfcwicey
 jeyw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798782964; x=1799387764;
 h=content-transfer-encoding:content-disposition:content-type
 :mime-version:references:in-reply-to:message-id:date:subject:cc:to
 :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=+pzN2Yk/KdOexwmNjgbKvLKipUhXJ3fMehAaRgiPn/A=;
 b=Gc6PGS6X/5NvYHewvZfxrxDEJm/dhLVcD30Mxc6W7ScpV72UI4npKi/+HiqnFlz/eY
 kNgEIwGbKJz9lsZSTvAbMYG6E8i9fXbpFWkG1Kb+GgEf+9lFcoh4pA55+wvkhcXkJ1NT
 gYQaQ+CDhMbGSzM2fhRQa/NABqpetb1KQ4xkIKCl7/Pj8ZIuOjk9AoVkTdkiXuaa9ETR
 sFJOr27Yak7R9CHLwsH0auP0+ZuBwzTtShmOFIRUFjhW1Qb8IFheGpZIgkznEEijssn6
 QIZNqVQgVlu5s28o9/uSclyp8MoxjkCUavHqfQR1oPxnlO1WqnepxEXyLRJurXkDMJsJ
 lHFQ==
X-Forwarded-Encrypted: i=1;
 AL+hErFSkDyvWM/mHieAZ8wMzODejPJW2z0IbF14Zq2bgzEjLa5QpK96zRQ/BkbzKl7OA2ivG+I+Qp3CoBQ=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uFPOpdgh/zhBSuCkmYpy5mtrOlN+CgSk1QbCErssLo+++o8ZNSq
 J6ULTdAJYXOnImzUrGHJn/fiJ4DTm+ou7y702eESh2bNJhsQ6RL7/Ez8
X-Gm-Gg: AZFdTZek4yvY3j8zfBZfl96CPvzMjWE4GcliK1foTzBO5YgjTBcozFBUtDvFlkojC0o
 LgCcAJXw+pBmn2YRFHIu8BKMO5K7U5DKJHNj/tt+4ldllSZvjtPW0x/vvCf1BTe41l6dWnXtefn
 1OGo47JBmA8LZvQyJATe2jRyRzT+GfECEh0kbxTfs7Oz3SrCG8l0fKGxqLCuIynd5hUB7YGfs4+
 p19YIjmfxNvoffVWjs95S9+L0eb5wfYMZO1c5cH3tfxZna/yz5SflxMMo+RmRaHqXA3jKFxbj4G
 fkf7fU9e5GHQNkhz+GVHhz4n1ercntSVtcNXR8TKTQoa7qaBGQ0WQO3S17Nkfs1IHQmErG9sJjc
 qzp3a1S1J5aYaDS0lT8Ir+or/z4GPe1idmgBLxmVFUUFqsTqvU9c7vEFiE0Clr7HONvLoyobapW
 F1zg2dXKOPZ5n+hRkGj8thAoP8DDe32a8LsMuRAE31iKQ53Pvta5yjyqiACbdK+qRffL3/DyxiF
 L/WtezZ/L+J0JF6sjpUzvuBMvPo8bOjRtXLnSunz4t+fQqpv9HEyL+DSkGrM+RCwnrjeI6t7dAN
 kNVH5DgeT/8nBnQX+sPAsu/E6esmiIyKgOBicRcfMWi05WfrwKJR
X-Received: by 2002:a05:600c:354a:b0:4bf:3357:2f1b with SMTP id
 5b1f17b1804b1-4bf335732f7mr271581835e9.22.1798782964160; 
 Thu, 31 Dec 2026 21:56:04 -0800 (PST)
Received: from ArchOarora ([95.179.249.152]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdae4f6307sm1072876295e9.13.2026.12.31.21.55.56
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 31 Dec 2026 21:56:02 -0800 (PST)
From: Oarora Etimis <oaroraetimis@gmail.com>
To: Aleksei Riapolov <tsbol@icloud.com>
Cc: Dave Stevenson <dave.stevenson@raspberrypi.com>,
 =?utf-8?B?TWHDrXJh?= Canal <mcanal@igalia.com>,
 Raspberry Pi Kernel Maintenance <kernel-list@raspberrypi.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, Iago Toral Quiroga <itoral@igalia.com>,
 Eric Anholt <eric@anholt.net>,
 =?utf-8?B?QW5kcsOp?= Almeida <andrealmeid@igalia.com>,
 Alex Deucher <alexander.deucher@amd.com>, Simon Ser <contact@emersion.fr>,
 Mario Kleiner <mario.kleiner.de@gmail.com>,
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 0/5] drm/vc4: Fix async page flip lifetime and
 validation
Date: Fri,  1 Jan 2027 06:55:52 +0100
Message-ID: <azc8lY2yEkpZkYaa@Oarora>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261231224332.55844-1-tsbol@icloud.com>
References: <20261231-vc4-async-flip-fixes-v2-0-a1f55b96d443@gmail.com>
 <20261231224332.55844-1-tsbol@icloud.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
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
X-Spam-Status: No, score=-5.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


Greetings Aleksei,

On Fri, Jan 01, 2027 at 02:43:32AM +0400, Aleksei Riapolov wrote:
> Hi,
> 
> two async page flips crash the kernel in vc4 on BCM2712, with and without
> this series.
> 
> 1. Atomic async flip of an overlay that is off. The ioctl calls
>    atomic_async_check() before atomic_check(), so patch 4 comes too late.
>    vc6_plane_mode_set() then reads state->fb->format with fb == NULL.
> 
>      NULL pointer dereference at virtual address 0000000000000048
>      pc : vc6_plane_mode_set+0x5c/0xbb0 [vc4]
>      lr : vc4_plane_atomic_async_check+0x48/0x168 [vc4]
>

For the atomic async check, sending it as its own patch might be nicer
for you — it's a separate pre-existing vc4 issue, and that keeps
authorship and merging clean.

> 2. Legacy async flip after two atomic commits with the primary plane off
>    screen (crtc_x >= hdisplay). dlist_count is 0, so duplicate_state()
>    sets dlist to ZERO_SIZE_PTR, and vc4_plane_async_set_fb() reads it.
>    The check in patch 2 does not look at visibility.
> 
>      NULL pointer dereference at virtual address 0000000000000024
>      pc : vc4_plane_async_set_fb+0xb0/0x160 [vc4]
> 
> Proposed fix:
> 
>   vc4_plane_atomic_async_check(), before the mode_set call:
> 	if (!new_plane_state->fb)
> 		return -EINVAL;
> 
>   vc4_async_page_flip_common(), at the start:
> 	if (!vc4_plane_dlist_size(plane->state))
> 		return -EINVAL;
>

I can fold the legacy async check into Patch 2, but then you'd only get a
Reported-by there. Are you sure you want me to include it? Or would you
rather send it yourself? Either way is totally fine!

> Tested on a Raspberry Pi 5 (BCM2712 D0) with rpi-7.4.y at 3e8f79254681
> (7.4.0), stock and with this series applied (patch 3 is already there,
> patch 4 needed a small manual rebase). Both crashes reproduce in both
> cases. With the fix on top, both requests return -EINVAL, and legacy
> async flips of a visible primary plane still work. Mainline has the same
> code, but I have not run it.
> 
> Could you add the two checks to the next version? I can also send them
> as a separate patch, and share the reproducer.
> 
> Regards,
> Aleksei Riapolov

Thanks,
Oarora
