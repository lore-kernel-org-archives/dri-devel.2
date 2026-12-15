Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1282B606A31D
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 22:45:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=G3NR2zsi
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 75D16112308;
	Tue, 15 Dec 2026 22:45:30 +0000 (UTC)
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com
 [209.85.128.46])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 931631123A6
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 22:45:23 +0000 (UTC)
Received: by mail-wm1-f46.google.com with SMTP id
 5b1f17b1804b1-4a2000d5fb1so8100175e9.1
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 14:45:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797374722; x=1797979522; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-disposition:content-type
 :mime-version:references:in-reply-to:message-id:date:subject:cc:to
 :from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=ukdhBBXgtoRlfwkC5Gu0Y1kXXe+r/nK6U+mB2Yf3e0w=;
 b=G3NR2zsi7tq1o/xTZkO+JzZNGVDTA6uWKtp4cWeXP/imZVEEKwY2Zh0XQ1w/K7O6rO
 yIhyoe06+DBGBCMofVYcHvtie1Lx3PDPqjNcRsaQPW9L0RRuD5n1ck4oJn0c8/8mENL3
 /nAGrBTC67s9KVI16K6VRIg9fOct/UyEG9ihGcJQ9DoPRQjutRCZn7eiwrCRQLqwTfbo
 zuY/tbvnuCJiVOEi9VDpJOK8ciCkJce9GrxsnGo28fc/7EhUSB63EzcYigQVTHGWs9SI
 A+nCRlQEFAoHr0To/Cy+9vD7TFGRgO0zITmV+FrMNzWrPc9+s3/Ozb5z1wqEvHn2F9Xi
 0b6w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797374722; x=1797979522;
 h=content-transfer-encoding:content-disposition:content-type
 :mime-version:references:in-reply-to:message-id:date:subject:cc:to
 :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=ukdhBBXgtoRlfwkC5Gu0Y1kXXe+r/nK6U+mB2Yf3e0w=;
 b=suu39EEUA3WFoEZM2HQxSYN4m02dH8LHIkaGHZTRCSJKqSnwm9Pl2aX/GG9GdRvqAs
 wP7QAQ8TGtODNIvho8v8bLCy9S6BE4ZO9FXj1B9pS0WRWoqoBFv1GIII3W6T1hYvMGy1
 CtLbpEwLeX/QJdrRpx8BkPSeYEPHWSaPpwuTPfdyjlqZLLAiLlty7vrWkaMhX/Z4R3P+
 +ZO1v6bdtdA9uT1Vb+s+Vq5niN3QCh0QVsbZsbjtbhMevNXA/45ZDCbqrKaEd5/uKmIL
 /IJFntxP9AKeFjLeA0zhQZD/ZLhOtTqgbdXrxWZ1SH5qKPlroyyRvC46RuSGWVi1qfXR
 8fBg==
X-Forwarded-Encrypted: i=1;
 AL+hErHosWYkSkyPYQ1ypi37fysQw2xvbhe35MwZ6OnFdaZ5wZa1nigXTfwCCQ2PoeZYMySkbcKqMVvA0FY=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uF3a2I3cb+iVoHs63ec70HURgI/sMfCVBtbIQyNM1vWXdEaRkq9
 EgMWgtc/j+ZgLV+0cIyizRXPtBeh2d8sWD6PlFjB6+Yb9JXpEGwQa8Ps
X-Gm-Gg: AZFdTZcxZRUqrHR7qfbNnVlQ/Mtu9ksh9rZL9uP6LcT+GVY8va7VQtOcmV9TSdJhxok
 NhtPoDhCdAzdQS0Ir4h2jgGJvhYi33VkJYoTjQGON+RhuCvpsrI9KdC550YlWTwHoAvX4OYGDgJ
 hb/NV5BpSQZoiCJdzBieXYRJaCp70+pdc5a5xjaeT7Kq+5bdpPVdTXqedMbXIwsQaqb6Gj8Bu2j
 FlupCTpeDULIR2qDK/XlzT64jLQM5wXJw/hVUeiVXtMWDvCWma6HjawfumtubnGl1QNnnGuXXeT
 MvYWzbpRwyX9vUAcIhz51pKFuvwae2A5wz9wJaxQAFvWoStb2vo52hLM01RzE25RlJ7xQnTfDR4
 UQs9XbO5xt6wqGEprjYOKM7ujhWCUmMhPywJExg0NtzWTh5MX0Y6IVKQBoirdf6uyJE8gJ57sbf
 Exaz1z1zB6iGWLMVCy7jtrLoe6HQ1xcYIbU6px5NKKwtes7/+d9+8Iq/emnQsH+yN9sK193iCIl
 z0To/ju04k7RGCE53pUNkqnwjYNDJ3B0K56WOlOt+tNqj5OVbjiClYomyGoTypsHuxQEKYapxin
 D39SnUDyBL9WwL3n1ZG3GNX3LaU6N51k71uOgEYn0/pPMKRoRQ==
X-Received: by 2002:a05:600c:1989:b0:4bc:3a74:5cd4 with SMTP id
 5b1f17b1804b1-4bd936aa0d0mr8880085e9.13.1797374721625; 
 Tue, 15 Dec 2026 14:45:21 -0800 (PST)
Received: from Oarchx1c ([95.179.249.152]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bd928131b2sm18401735e9.0.2026.12.15.14.45.16
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Dec 2026 14:45:20 -0800 (PST)
From: Oarora Etimis <oaroraetimis@gmail.com>
To: Sidharth Saha <ssaha2000@gmail.com>
Cc: Louis Chauvet <louis.chauvet@bootlin.com>,
 Haneen Mohammed <hamohammed.sa@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Melissa Wen <melissa.srw@gmail.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] drm/vkms: stop the composer before the vblank state is
 released
Date: Tue, 15 Dec 2026 23:45:13 +0100
Message-ID: <ayHAwJlPR6_obiKC@Oarora>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <51ca0c6e-a060-4073-ae65-df49ef58b3a7@gmail.com>
References: <20261209161551.560226-1-oaroraetimis@gmail.com>
 <51ca0c6e-a060-4073-ae65-df49ef58b3a7@gmail.com>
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
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 15, 2026 at 01:47:23PM -0700, Sidharth Saha wrote:
Hi,
> Hi Oarora,
> 
> On Wed, Dec 09, 2026 at 05:15:51PM +0100, Oarora Etimis wrote:
> > The writeback cleanup runs after dev->vblank is freed and calls
> > vkms_set_composer(out, false), which can put the vblank reference on
> > freed memory. Drop the composer reference in vkms_destroy() while the
> > array is still allocated, so that cleanup observes composer_enabled ==
> > false and skips the put.
> 
> I've been chasing a different bug in the same place, and I think the
> fix for it changes the premise of this patch, so I wanted to raise it
> before either of us goes further.
> 
> kms_writeback@writeback-check-output times out on vkms (out-fence wait,
> 1 s) whenever writeback-fb-id ran before it in the same IGT process,
> and every writeback test then keeps failing until vkms is reloaded.
> That's the sixth kms_writeback entry in vkms-none-fails.txt; the other
> five come from CI's pinned IGT, which I'll report separately.
> 
> The cause, as far as I can tell, is that writeback and CRC capture share
> the composer_enabled bool (the "Writeback support" item in the vkms.rst
> TODO). The writeback core cleans up a job from system_long_wq after
> signalling its fence, so job N's vkms_wb_cleanup_job() can run after job
> N+1's vkms_wb_atomic_commit() has already enabled the composer. Its
> vkms_set_composer(out, false) then disables composition while job N+1
> is pending, so job N+1 is never composed and its fence never signals.
> With temporary prints on drm-misc-next (b95aec41b479) I see exactly
> that order: queue A, queue B, A composed and completed, cleanup A, and
> no composition of B.
> 
> It then stays broken because drm_writeback_signal_completion() completes
> the oldest queued job: B stays at the head of job_queue, so each later
> job completes its predecessor's fence instead of its own.
> 
> Reproducer, on a freshly loaded vkms:
> 
>   kms_writeback --run-subtest writeback-fb-id,writeback-check-output
> 
> It fails every time for me, passes with a 200 ms pause between the
> two subtests (--hook 'post-subtest:sleep 0.2'), and passes when they
> run as separate processes.
> 
> I'd like to fix this by replacing the bool with a reference count: one
> reference held by CRC capture while it is enabled, and one per
> committed writeback job until its cleanup. A quick prototype of that
> makes the reproducer and repeated full kms_writeback runs pass, with
> kms_pipe_crc_basic unchanged.
> 
> The overlap with your patch is that a refcount takes away the
> "composer_enabled is already false, so skip the put" behaviour this fix
> relies on: a job still holding a reference at teardown would drop it in
> its own cleanup, after dev->vblank is freed. So the teardown case would
> need handling in the refcount patch itself, probably along the lines of
> the drmm release action the Sashiko review suggested.
> 
> How would you and Louis prefer to order this? I'm happy to base the
> refcount patch on top of yours if it's going in, or to handle teardown
> in the refcount patch instead, whichever you think is cleaner.
> 
We already have a similar series in the review queue --thank for your contribution!
> I used an AI assistant (Claude Code) to help investigate this and to draft
> the prototype; the reproducer and test results above are from my own runs.
> I'll write the actual patch myself.
> 
> Thanks,
> Sidharth
