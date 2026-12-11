Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1492A606A31A
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 11:50:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=L4WpjYlc
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 745B910E1E6;
	Fri, 11 Dec 2026 11:50:05 +0000 (UTC)
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com
 [74.125.82.179])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 344B310E1E6
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 11:50:00 +0000 (UTC)
Received: by mail-dy1-f179.google.com with SMTP id
 5a478bee46e88-33bf40b0c8bso1706900eec.0
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 03:50:00 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796989799; cv=none;
 d=google.com; s=arc-20260327;
 b=d6i5Rj7056oKi+oiyKoJJ2Yxb9v0eNryEzcNzWVXCOu34TZxPmaLf0voI8pQDkjmj2
 Zozvt2bRMEKGfzvjHfs3+x0awsxVnCz8tQDYz7DLUNbjcCFGW3HIGkTX1bdwHbAWD08q
 5XV/WqwIssRW0qalzmDwcPWTgJTyEjnFbU8Q1cRhfBBq78Jpikh/Wcw1R5wiH5v3w2DG
 J2UYqbt52PCbkuiI1Le6T/BE6ST85oZDpeprcFGV8aU8BSqlPvhovEQXzhR1CzitXpk7
 vmbYpcx/1JCF70E7NEhvVoMufCzsiNu5eyYX01ROrsPxnmgLwghUozpDYpLBc+3e3EPJ
 B26w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:dkim-signature;
 bh=KotE6rrN7jGLw2LRjJahANvMmMFY7aEnf+SVKO+j2yw=;
 fh=UHv6qNdt9XbfYRPRI+5O8IHSC/UkpGBqV913+l6ex3M=;
 b=eWkd7y0aNiKg9s9zsF7GP8rlXkY0Sbi7h41F4Pqxq24SOIbZh5subLOqQBchGFIFMJ
 TYgpjK+V48lTUjgM3/Xp7iIM142+jeZB8Ct3gZAbsvoCiePGG5xSub0gJ6lQ1H0RR0AU
 rWoVfV2QL+uv/I9U64M4FCcb1yRbhePm5uNd1tL/Ff0TNcSrdK+kX2aWS0eMMdkMA8gM
 7tbM/AXWrn5PXH1H2P06c8xmKcZYD2BRTNmlA+TMHYneJ8oBVoMuzcEJDFJttLAFg/fD
 Z0PR0ERXory4M7Jsmuv+JLbD5zusxBmhsqH5U5s6pTCT7ILrkokU6xlvXu+gkl1IGv7l
 sATQ==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796989799; x=1797594599; darn=lists.freedesktop.org;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=KotE6rrN7jGLw2LRjJahANvMmMFY7aEnf+SVKO+j2yw=;
 b=L4WpjYlcOqqQTtSDi4Z7GDxxurchDDJNpfAmbpLeOG90Wb0/7mRrtxlGd/0dBpKQIo
 H/yhBYJOvsehl0SrvLRATuA88MP2ViMT9VF+12k4k+4Vscnp04jb8MaJj8HmKvYptTxF
 b7MD1eH7nAJlJnEDgtidCUuKvOJ65uUqwf96bdNQAOOpkhEBNsQgcls/3DxrRFquEF/6
 3vibIajAzVtZACEPnx4NWnu6pVi2ZSiJ0G4Ch+CieVO+iMh51HFqAibQl90HzpbbczEd
 ehverOf4Rzf+J3VWnK0CrasEeSysPPefA142b2BdNw6r4J+bSWQlQh1nzcUXUPHFCJo9
 CL2w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796989799; x=1797594599;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=KotE6rrN7jGLw2LRjJahANvMmMFY7aEnf+SVKO+j2yw=;
 b=t5FMeEa8pyPRLHxTnjVtY9ZklnEn1OrIqBytqrPsb3bmZYzFlUR/fvgPsg48NXMC3S
 L5gfpuRFocr1Eu074qcalP5R40uPvkMxklANsVSuDS1qoahKtH7QSkWPZj1VbEHKrSTV
 Oj2Pve+YgC8rPL6AE2kRlKVN/6LYKehNDFF+AX+ArhlC5CfEmCqKkXcXs2aLzduFWTHv
 OzkwpSt/lXd9FpqdnYuOmxYFjJ9ZsTCd50cfi+8thT+dVb8Eyg9rWdBKsnzJzMt0ZN3O
 FkMLmd9TMYV8WgaXoyPBAC0BtkEZ+ZCH4lTkub0dBLoqTu5J3YpRcnzau/QD7wBOPKd7
 BPMg==
X-Forwarded-Encrypted: i=1;
 AL+hErG3oFHcWPQ4PutxudEoqMzD2RdtUUX/su2jKl6WKM/6f0vcv/Zh8nE2Oy/zr6udxLg++f8ZzCL76MQ=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGyoYTxwcvOZ6nJ4i/Y1z5ljWS3qRI+xPi94TkSWnrXd+rLUdkr
 LY7bRE9dDv2Yqit4wOsLR3T9n0J6d4UzN37OLNp2cR1fwoXhXGexem3PYS28XT+GFGrGIM/hz5M
 0UWZgHa4s+GMrlyHbmveGKQs22No+IxQ=
X-Gm-Gg: AZFdTZdDpBdKLTdXLtdhJ9yKiNsMWCKjoVUzqkKAQrrpWv2GRvdB+rwBr8RgT6Cdrip
 jPm4+rGF7HBCqsD0WBM1SWGDTRB2t6whSEOSTeWDbgduYevFPtWw1h/pDGJhJI8jIcX0COt5ykv
 xe9kkkC5WKRj/r3CyIJGOyh19KWLsk4vcG1LZuMJy5xrbemPdG/hNmL5kFfTJUQgglxn/Pxv9U0
 tR0yCsYgT81vAI9Rijww8Gc3GWjoT87Zf7qJDZzoPAZc19XYSqNKNa57gS06qQSDYEx9Lt7D1ax
 W8M+g8jl/ULkIKgMXrba6qCXMmkoyOadf3i8EMq5sUnWcPRCWhAyulsMnoIRYpybt4VYps7K7wf
 LzvjHroBWws8Nac1MWO+D9exnftnOcB9pB3DsnfTrHlFftWaksKbKRC+IhVVlVfE4+1oOmvVJ4P
 vvfEpCVSJHJ/0ykrA=
X-Received: by 2002:a05:7301:678f:b0:387:5117:e0 with SMTP id
 5a478bee46e88-389e35a5bc6mr2227996eec.7.1796989799440; Fri, 11 Dec 2026
 03:49:59 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261120-etnaviv-gpu-freq-trace-v1-0-445fc6eacddf@igalia.com>
 <20261120-etnaviv-gpu-freq-trace-v1-7-445fc6eacddf@igalia.com>
 <2c16c8f0a5bc44fdc767d7830781ca1ef943cb65.camel@pengutronix.de>
In-Reply-To: <2c16c8f0a5bc44fdc767d7830781ca1ef943cb65.camel@pengutronix.de>
From: Christian Gmeiner <christian.gmeiner@gmail.com>
Date: Fri, 11 Dec 2026 12:49:45 +0100
X-Gm-Features: Aa3M54p0h3LHeKolBDrIqlhUIONSKfKnW-77YFeMFpnD3bXqD0d-z-Jx2cxWmgM
Message-ID: <CAH9NwWd=335T320-5MfR0J40zgFNCSszuO6FwTY+i+J_xKGUhA@mail.gmail.com>
Subject: Re: [PATCH 7/7] drm/etnaviv: Add an ioctl to read back GPU clock
 changes
To: Lucas Stach <l.stach@pengutronix.de>
Cc: Russell King <linux+etnaviv@armlinux.org.uk>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 kernel-dev@igalia.com, 
 etnaviv@lists.freedesktop.org, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, Christian Gmeiner <cgmeiner@igalia.com>
Content-Type: text/plain; charset="UTF-8"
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
X-Spam-Status: No, score=-3.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Am Fr., 11. Dez. 2026 um 11:02 Uhr schrieb Lucas Stach <l.stach@pengutronix.de>:
>
> Am Freitag, dem 20.11.2026 um 11:40 +0100 schrieb Christian Gmeiner:
> > From: Christian Gmeiner <cgmeiner@igalia.com>
> >
> > Userspace that converts GPU cycle counts to time needs the core clock
> > rate a job ran at. The trace event has this information, but only a
> > privileged tracer can read it.
> >
> > Keep the last 256 clock changes per GPU in a ring buffer, 10 KiB per
> > GPU. A record is written together with the trace event. It has the
> > same times and flags, the rate after the change and a sequence number.
> > The ring only fills as fast as the thermal governor changes the
> > cooling state.
> >
> > Add an ioctl that returns the records newer than a given sequence
> > number. It also returns the newest sequence number the kernel has, so
> > a reader knows when to call again. A reader that has fallen behind
> > sees a gap in the sequence numbers. The caller passes the size of its
> > record struct, so the record can grow later without a new ioctl. The
> > first clock setup after bind is recorded too, so a new process can
> > read the current rate.
> >
> > Bump the minor version so userspace can check for the ioctl.
> >
> How would userspace correlate the clock changes to when a job from its
> context has actually run on the GPU?

Mesa takes the CPU time at submit and the timestamp of the out fence.
It uses the rate of the newest record before the fence. A change after
the submit is fine if it happened between jobs. If the BUSY flag says
a job was running during the change, the rate is unknown and Mesa
drops the timestamp.

> If we only change the clock
> between jobs, why can't this be a per context ringbuffer with
> statistical information about the actually executed jobs? An entry
> could then be something like
>
> fence ID (so userspace can match it with its submitted jobs)
> start time (timestamp of the scheduled fence after the job is finished)
> end time (timestamp of the finished fence)
> clock rate (the GPU clock rate used during execution of this job)
>
> Maybe throw in some reserved fields in the entry, so it is extensible
> with more information if needed.
>

That is simpler for userspace. It gets the rate of its job and does not
have to match time windows. I will do it this way in v2. Two questions
before I start:

- Fence IDs of one context are not contiguous, so a reader that fell
  behind can not see a gap. I would add a per context sequence number
  to each entry. Is that ok for you?

- Mesa reads the entries when it resolves a timer query or a u_trace
  flush, which can be a few frames after the submit. glmark2 submits a
  few hundred jobs per second. I would start with 256 entries per
  context and allocate the ring on the first ioctl call, so contexts
  that never call it pay nothing. Does that sound fine?

-- 
greets
--
Christian Gmeiner, MSc

https://christian-gmeiner.info/privacypolicy
