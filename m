Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19E5E606A31F
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 20:47:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=J7fnREZ3
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8005410E247;
	Tue, 15 Dec 2026 20:47:32 +0000 (UTC)
Received: from mail-dl1-f44.google.com (mail-dl1-f44.google.com [74.125.82.44])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D651C10E247
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 20:47:25 +0000 (UTC)
Received: by mail-dl1-f44.google.com with SMTP id
 a92af1059eb24-1a2af4c8d00so2190542c88.0
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 12:47:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797367645; x=1797972445; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=gwLJ5KCNOQnfVggdzUsD7Jfvg7s64XOImd9qdIdyCVk=;
 b=J7fnREZ3Z2h0KjinjLHR5plagT8xyie8F0XGyfhvC0eacmnlNl7LQloP6fJO2TAziU
 ryMXyAHetPVfveRIU5sQi29Mmz+hE5Of+PfvKcH0GZn1A6jPuW86gPWCNH/qpTjFUpyZ
 coTDlUj/NpeguPk4JfG0AUibUoFZiRFuXUk/kpsn9TL2nCKR6sefJkziOy4tD+w14gio
 AEx/aMOSxHEMujwDpt9FKZ5si05VuMyOeRy9gt5KYjEiOdrPmc5vz7bDVn1hwbTmv98L
 L9jIBX/3S2XNSpfl1Nft3nee095dTqC5n6A356kVAgmz8ksv3rHbSu12n0fXBvwQgHwS
 y03g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797367645; x=1797972445;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=gwLJ5KCNOQnfVggdzUsD7Jfvg7s64XOImd9qdIdyCVk=;
 b=udzdZls+pKsbqhT9n3TxDnHVc5Fc71wPW3F3fi6NS+l4dWLQaIGCqP3Le3uDU4cLui
 oPKs/UI1HNvRcYg08D9i2WC0i1NqWGmFeL99TkdCR80yf4rICi9mJ3rU5exJhvFWSi8N
 ZUad+91cNsT4Fz2uilPe8HHjgb9xEH9FYBwfjttx/ca9CVxfPQFIiDGGa++ExOLy0+Xe
 3tYMAYCzXdj3cNqqG07HL0XBBU6nQC2/POZZtlNn+XdjFwqwNmcVXhGdmH9DUpnQLxZE
 UqTZdodbeXNhBBP3xKKm4MibuW6wtxlbhlebtr37DUXYnEI4Jq5jG4XG484Rv2ad/akD
 sxEw==
X-Gm-Message-State: AB4q+uGu+AlMLvqMf1SyENhU8WbL5kUAaJ1N0nwYxTpCMtlDRgTVlfRA
 fCIWLHiLDV+xiwSCONqmQbFS1mYaZTeVkZij4xBcZ13ruR/5P+vA26Ho
X-Gm-Gg: AZFdTZctDpxkQChwuORpRp16G+gp6C2kxhfy0FiakDJbRtHgjDiHN+zSQcf9J8bnxEc
 K8ZSQiIhHFcbp18Jh2ogMLWzh8tsQXfszSvJrKpA7Vr4xr2Si1GShJTACPfQs5cK3qGGjElA/nr
 98CHvN/ABWdrnmHfkyTOJe7cnfOjapbyFs10ikcIb8JsdJu/DXyG8Z+z5PeBMhxfQEaIFXDZaXF
 Km8IuH0egVsinVb5SoECNTAqIqSWxkbX4kbTupLZCrP7GltR4JCsHOi0GhpSTNgqVtcUktQiklt
 zNNMb7c97y0/ZqpLbQe/XA3XnC9LX42BdmKqr/MoHTFKL3p0pCpusYfbGqcjjICONpR6RyzrlAh
 AcaNiuexNtVYPCayvy7y6KWNDknV2E+SsAuA1Lp8eMUl9IQeAlXPEHguh7jFlOTZw7cJP0ZRd57
 ossX76jaTXdwDaS1yFD/hSey9Hx75Rh45TImVq3jvRcFTHcQkyGxHfiAhAat4TnfnOfIbWSB4Sd
 q0Z6unPHZ6ktdxTQFZ4JZADZc934cQJ6gbATLIqH47JHUgFsHroCvnsh9/teZ8PbjCGURxIBimO
 fDDyr/7p/QZEeMu8pUlzy/klZYe6H43IvYzMmBxPUC3yxNQC100AIqKlvmqR9KfFA8D0kXMHO+p
 oosvHXHoyqNBwyd0rhXgt7li2q77h
X-Received: by 2002:a05:701a:698b:20b0:1b3:a927:f17a with SMTP id
 a92af1059eb24-1b85ae260d4mr664017c88.5.1797367644794; 
 Tue, 15 Dec 2026 12:47:24 -0800 (PST)
Received: from ?IPV6:2600:8800:1aa1:b100:a19b:d23a:f2a5:b5ee?
 ([2600:8800:1aa1:b100:a19b:d23a:f2a5:b5ee])
 by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1b7841d8409sm5808496c88.12.2026.12.15.12.47.23
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 15 Dec 2026 12:47:24 -0800 (PST)
Message-ID: <51ca0c6e-a060-4073-ae65-df49ef58b3a7@gmail.com>
Date: Tue, 15 Dec 2026 13:47:23 -0700
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] drm/vkms: stop the composer before the vblank state is
 released
To: Oarora Etimis <oaroraetimis@gmail.com>,
 Louis Chauvet <louis.chauvet@bootlin.com>,
 Haneen Mohammed <hamohammed.sa@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Melissa Wen <melissa.srw@gmail.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>
Cc: dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org
References: <20261209161551.560226-1-oaroraetimis@gmail.com>
Content-Language: en-US
From: Sidharth Saha <ssaha2000@gmail.com>
In-Reply-To: <20261209161551.560226-1-oaroraetimis@gmail.com>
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
X-Spam-Status: No, score=-4.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Oarora,

On Wed, Dec 09, 2026 at 05:15:51PM +0100, Oarora Etimis wrote:
 > The writeback cleanup runs after dev->vblank is freed and calls
 > vkms_set_composer(out, false), which can put the vblank reference on
 > freed memory. Drop the composer reference in vkms_destroy() while the
 > array is still allocated, so that cleanup observes composer_enabled ==
 > false and skips the put.

I've been chasing a different bug in the same place, and I think the
fix for it changes the premise of this patch, so I wanted to raise it
before either of us goes further.

kms_writeback@writeback-check-output times out on vkms (out-fence wait,
1 s) whenever writeback-fb-id ran before it in the same IGT process,
and every writeback test then keeps failing until vkms is reloaded.
That's the sixth kms_writeback entry in vkms-none-fails.txt; the other
five come from CI's pinned IGT, which I'll report separately.

The cause, as far as I can tell, is that writeback and CRC capture share
the composer_enabled bool (the "Writeback support" item in the vkms.rst
TODO). The writeback core cleans up a job from system_long_wq after
signalling its fence, so job N's vkms_wb_cleanup_job() can run after job
N+1's vkms_wb_atomic_commit() has already enabled the composer. Its
vkms_set_composer(out, false) then disables composition while job N+1
is pending, so job N+1 is never composed and its fence never signals.
With temporary prints on drm-misc-next (b95aec41b479) I see exactly
that order: queue A, queue B, A composed and completed, cleanup A, and
no composition of B.

It then stays broken because drm_writeback_signal_completion() completes
the oldest queued job: B stays at the head of job_queue, so each later
job completes its predecessor's fence instead of its own.

Reproducer, on a freshly loaded vkms:

   kms_writeback --run-subtest writeback-fb-id,writeback-check-output

It fails every time for me, passes with a 200 ms pause between the
two subtests (--hook 'post-subtest:sleep 0.2'), and passes when they
run as separate processes.

I'd like to fix this by replacing the bool with a reference count: one
reference held by CRC capture while it is enabled, and one per
committed writeback job until its cleanup. A quick prototype of that
makes the reproducer and repeated full kms_writeback runs pass, with
kms_pipe_crc_basic unchanged.

The overlap with your patch is that a refcount takes away the
"composer_enabled is already false, so skip the put" behaviour this fix
relies on: a job still holding a reference at teardown would drop it in
its own cleanup, after dev->vblank is freed. So the teardown case would
need handling in the refcount patch itself, probably along the lines of
the drmm release action the Sashiko review suggested.

How would you and Louis prefer to order this? I'm happy to base the
refcount patch on top of yours if it's going in, or to handle teardown
in the refcount patch instead, whichever you think is cleaner.

I used an AI assistant (Claude Code) to help investigate this and to 
draft the prototype; the reproducer and test results above are from my 
own runs. I'll write the actual patch myself.

Thanks,
Sidharth
