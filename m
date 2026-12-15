Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0227606A31F
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 08:34:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=U8lxl1cs
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 39B8A11255F;
	Wed, 16 Dec 2026 08:34:44 +0000 (UTC)
Received: from mail-ua1-f51.google.com (mail-ua1-f51.google.com
 [209.85.222.51])
 by gabe.freedesktop.org (Postfix) with ESMTPS id BFA2410E294
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 17:46:31 +0000 (UTC)
Received: by mail-ua1-f51.google.com with SMTP id
 a1e0cc1a2514c-9828fee1b4bso285058241.3
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 09:46:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797356790; x=1797961590; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=QZHCJOwYFxIITe5S8oWYAWk7HDxfnHgNOlNEe3MHQNc=;
 b=U8lxl1csHdFEKt81ImxRCyxaKh932SJPgita+E7lIjuVm2JKbxg4PLECQGHCVqcoVb
 ssNDHZowcf5Krws/ZjjATH5VF1iD5JdYEYux3l+Vo7Fy3d6L+P32UvN9dmHHFN8C6fG/
 uc6EWvA4pmH5MmkAkpIp1qIXGuNhArRV1sM+T3xpLvi5pkdMIugp4ltoG0E2l9EbcRhD
 vvz/BFWeFK/BkpfDEtcFbQzW8YOLfk0/zAQcjtoVkFkzp0kRyp2TVpRBUgIqTdccdqEG
 wddQyv9OK5QT2xQsKDQxXTCklJlE2w0NmaOpmVfe8hDqBoowYlxpAecczaWR3clX8Yd1
 NPBw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797356790; x=1797961590;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=QZHCJOwYFxIITe5S8oWYAWk7HDxfnHgNOlNEe3MHQNc=;
 b=XI9odgkWHPqz2e6i81C/OUFy6CkJtcYoauQ0l8CfE9De2lKKRNXGu767/RQ0ows4pP
 bQv/5mNAUCWBtq4Jee+VCPvtUO27yjqGB/HPY2KHVnKJ/XKCvayE9VRJbEO6Mcjb8INY
 aEdSAp+Crq99vb1sDj8QLoSHElRArUNohJXoa5gPYa49bqbrzmCm9duOqOV4Kb4YIU18
 Wj2kbwwqxFNgjCMSC4Nqja2MprMYXvPpOego8WZT37+eEsSWOYd7SX7mK9Sk9oaH4sed
 zsc78kx+7Bpwk502e2lp/eir2ti31Bk/ImcCJ0oGE5Y3mKG2cI0WDYONpxzb0YUxraEu
 UXqg==
X-Forwarded-Encrypted: i=1;
 AL+hErEC2Ze4rLXu3h/zMT6kEJOC6JZWVwpWOGVS3yA+b9X7IU9YY5HvrVx0ewhamMOzdbfQDXWKFiaejEY=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHLAFVzItwUl9N+ahthV65oBhBsJ2lHlgNRTHRr/WoAl4vgvI1x
 3y9ftv9AG4xL+aChybfjG68njTc4rp8ibLkxD80I/Inl6A5fcMXJbHQu
X-Gm-Gg: AZFdTZeSBgQ0JharJxyK7n75e/ER9Qzq3BhsmnyD+6QPf3Wf/iRBEn1c5cq1QUkbhNn
 TF2GtcXdmsl7+K7Q1DzvjNzvtugL3797FBuyFCkc+/d7WwIJLyMxEmQ0d5eL10Q1evrWdM30cMe
 rLuagE1iBxp+nOe3kSAjRHXU+xoumJkyUxmhUDoSmNGYTTFne9exCn5pBJYEmyuEOUhBRLw8B9D
 VYZM4wr51tA4VQuFeMsEFBdliaaUjCjerTFDl6v4ElN0toAME6nxbzkf65Vy2fP3kxmsAEM01GA
 0UEGi4QAUiXKrVK0gYyv90Z0d/YZ8aVk4PSsiBKgCUUu9/fHUJBm+0fV5wJQAHvgCsL5BFlNPlF
 MR/EkHOc6QQfYnfRUfc8zV7Kg+whZAkD/QzwgapdGi9eueLWcRZLtXOM2jozdqU7na83LcmXaNw
 2QTen9d2HdXm1Znw70dqkzy7d556viWn+drkk/LpKD8BhcSde29GO539+T37v37MkWs/tsvKF4D
 jReKwbIQ/dfIjGHY6gWbyQ1hxQMMNMpr0it+xuHS0VAb3wQtC1eTK6+ODmV9qxSnNcHw4a5xMga
 W7O4tVa7ltgu4GYHaFuhvF3vd1SUb5Wk1EP16SK4IVydburUejvoorK9L9qUBxAaxF4Ua2cFXuq
 4ISBiy1J1LniO0KVF3svunt6EWFyR1uPNceS/gXQPTOllOdf+zj90NHJwh4D5/ArcZbLzfWRhh8
 tXsOwQGQ==
X-Received: by 2002:a05:6102:3e94:b0:7db:1778:fb53 with SMTP id
 ada2fe7eead31-7dbd035ef8amr166996137.32.1797356790409; 
 Tue, 15 Dec 2026 09:46:30 -0800 (PST)
Received: from freyja.local (dynamic-acs-24-101-237-33.zoominternet.net.
 [24.101.237.33]) by smtp.gmail.com with ESMTPSA id
 6a1803df08f44-92426a68c57sm15417706d6.44.2026.12.15.09.46.29
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Dec 2026 09:46:29 -0800 (PST)
From: Alexandre Bury <alexandre.bury@gmail.com>
To: ville.syrjala@linux.intel.com
Cc: intel-gfx@lists.freedesktop.org, intel-xe@lists.freedesktop.org,
 dri-devel@lists.freedesktop.org, rodrigo.vivi@intel.com,
 uma.shankar@intel.com, joonas.lahtinen@linux.intel.com,
 tursulin@ursulin.net, airlied@gmail.com, simona@ffwll.ch,
 jani.nikula@linux.intel.com, chaitanya.kumar.borah@intel.com,
 ankit.k.nautiyal@intel.com
Subject: Re: [PATCH 2/3] drm/i915/hdmi: Allow fastset for AVI,
 SPD and vendor infoframe changes
Date: Tue, 15 Dec 2026 12:46:28 -0500
Message-ID: <20261215174628.1854680-1-alexandre.bury@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <ayFrF5p8OV8gA8cB@intel.com>
References: <20261215012727.785000-1-alexandre.bury@gmail.com>
 <20261215012727.785000-3-alexandre.bury@gmail.com>
 <ayFrF5p8OV8gA8cB@intel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Wed, 16 Dec 2026 08:34:36 +0000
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
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 15, 2026 at 06:30:15PM +0200, Ville Syrjälä wrote:
> The video DIPs may not be double buffered, and the transmission
> line (and/or double buffer update point if the DIP is double
> buffered) may be different for each DIP. Live updates of the
> DIPs might therefore result in corrupted infoframes being sent
> out.

True, the patch doesn't make the update atomic. Disabling the DIP before
writing it doesn't tell us whether a transmission is still in progress,
and if the enable bit is double buffered, the disable may never take
effect. The HDR infoframe that is already rewritten on fastsets has the
same problem, but this patch does make it wider.

> To make this sort of stuff actually safe we'd need to figure out
> the double buffer behavior and transmission line of each DIP, and
> then come up with a way to make sure the update is atomic.
> Unfortunately that stuff isn't really documented for older hardware
> so this would potentially require some amount of reverse
> engineering.

Maybe we can start with something narrower. gamescope setting "content
type" to Game only changes the ITC and CN fields of the AVI infoframe,
which stays enabled. The ACM PRM (Vol 12, p. 304) says:

    HDR (GMP) metadata, VSC and AVI are double buffered.
    Most recent update at DB point will be used by HW.

On p. 287, the same volume gives the rising edge of the delayed vblank
as the double-buffer update point. If the whole AVI infoframe latches at
that point and is sent after it, then rewriting its data in the vblank
evasion critical section (without clearing its enable bit) would latch
it together with the pipe registers. But the PRM doesn't say which
update point AVI uses, or on which line it is sent, and I have no HDMI
analyzer to measure either. Do you know whether AVI latches at the
delayed vblank on display 13 (DG2, and Alder Lake-N, which is what I
tested), or at the undelayed one as M/N and TRANS_VTOTAL do, and whether
it is sent after that point?

My reply to Sashiko on patch 1 was too categorical about this: it said
that the DIPs go out a line or two after vsync, but the comment in
intel_vrr_use_optimized_guardband() only says that many HDMI infoframes
do.

On p. 307, the normal DIP write sequence waits one vsync and disables
the DIP before writing it. The MMIO sequence for dynamic DIPs only
writes the data, but says to "Wait to be outside the VBlank region".
Which sequence applies to an enabled AVI infoframe? The vblank evasion
doesn't keep the writes out of the vblank: a commit that the evasion
delays can write at the start of the vblank.

If the AVI timing can be confirmed on some platforms, would you be open
to a v2 that only allows changes to an enabled AVI infoframe as fastsets
on those platforms? It would program the whole AVI infoframe and keep
the state check against the hardware. Changes to the enable bits, SPD,
the vendor infoframe or GCP would still need a full modeset, including
the first commit after boot on my machine. Would a separate patch that
stops rewriting the HDR infoframe when its data doesn't change also be
useful?
