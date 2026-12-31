Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F7A5606A31F
	for <dri-devel@archiver.kernel.org>; Thu, 31 Dec 2026 18:04:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=z7XJ3lBA
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5698410E302;
	Thu, 31 Dec 2026 18:03:57 +0000 (UTC)
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com
 [209.85.221.53])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1220B10E302
 for <dri-devel@lists.freedesktop.org>; Thu, 31 Dec 2026 18:03:51 +0000 (UTC)
Received: by mail-wr1-f53.google.com with SMTP id
 ffacd0b85a97d-4efce28383aso5077681f8f.1
 for <dri-devel@lists.freedesktop.org>; Thu, 31 Dec 2026 10:03:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798740229; x=1799345029; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=JpNM4FiZQ8jII6XmuQp/jluaRwYswo3OorGG4X4Im2U=;
 b=z7XJ3lBAAHYkJxUQ/FXeTMIIXq19LmCAPX3LsQ16EC7SWj+SBiYyFwOpzno/HYVZIk
 Pp953FnKZ+FF1iabw01VWuOL/26KtLlzPA9K70PwhyXJZqcELp3Sap0XH9N4VjpyjeHy
 MbVbtpYOEhezyEm84rsxZRhPMESsfiUDP4TJhCwTF+hGWJWE7Px63OcZzMOpz3pFBBb0
 prFGG4B2CrnYFfI6inGOF4WMZ2YOzQVwuL0y7K6xhc4vnzlfAWlqg0Q1ji5SxxzWCg33
 RtZ4H+GfF6ndOJfM0ryBe9f3D6mUjeNR4yPc3XATKJB2M13jxaLSeSiMkSrmVx5s5xTS
 O93Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798740229; x=1799345029;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=JpNM4FiZQ8jII6XmuQp/jluaRwYswo3OorGG4X4Im2U=;
 b=cA1a1Ceg4TJpuwRF21uRXamDMmxrmV1fObKXClFIOt7PzSXPIA8xqrs0w+dvh0Hu1f
 82cMB8UlQeB2h0UbdKaPt5GGUoFFdmPmrM3Zh1IdcqMj12kcyAanxqwP4pNLQz+myqxY
 GG1mRUSbNHb346mEE0oOv6QpDRW2xICFkL/der9rfruvaJTI2MyQhntYPKmjk4IzOoLo
 wfFsy+qyNDlg2k0Qw+Riy+h3LlZxdjO2QNNfpl0zUymYRuiA9C4U1ubI9Ie97w0yom7G
 MoT7meuqxjSmDqnLynPaTHejSJu7Q+8Yzw0k6PXoDavFKbYdPbfq14MM1ZZ93GCSNe7O
 8Rng==
X-Forwarded-Encrypted: i=1;
 AL+hErGW+3V0Bf6BPmyMwWKcZh7XDpb5x0Is7bet9iBHeLX/WraE5mULOuaIKEudpfpy3uGUa9Gs8USMOiA=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHRyVHkrgT6JEc5fK64Bu3yXKnDF+NvEe5X9KlTG37wXXwbz7dj
 GnCZR5QDq0Yi5fNDgtu37Yw1Uc9W/PCSeyEhEl6XwcwOOaNja8KVIybbtuyQzhfyOFRdhg==
X-Gm-Gg: AZFdTZdnBH4/13ClSSJuKBeXJc/zbHGjByvLM1fN93QKc1KP1mNye1CRrelTbpXMZKG
 fasCYtq7EqrJ4t3X0bBh3h7TdpqY22PlaeYwzpS9XQvj/TXa2EIB5sAvGMueDIqdlabdNkrGTa+
 oGamYgNTAETlzp9qcJNeJ3V3HzEMM1BkOjdATt4VsZLINU+5enqWCqNBVUiLfVDc7nKNvGl/JLZ
 vgRvzqa3EaKXt8V+4lanZKDa7HC8HALfc8TDBdbnYE19nnp8611DePGeYOKRbwob2PqF974P0MT
 ABEEWP49totIsiVF6MgXBxNCDg+yqkwLZVLc3FrtAmteFCGErcW8/SryDq8Gqw8egKw75Q42379
 bmHqdRaKtlwpif0e0QmMbC/gu38D4MyF6vM3mo05u/fxw/EsYfJyq3ML+tvnlFx5sLFGHWKD3y3
 d+wo4KgMMKLdFZHQpxF50eyCyR/nCr5RPFyqBitfsnDzNaYifrSLoc8x483ucHmkV1w199j033n
 tLXPqj4VzGSUiBSE616CO89jeFpIzCDx5F2hCQsQsMT2ZVy/hbZCd0Qz+hcWqEyFnBkVjUbh70Z
 P7ssAvIBioLCoVx3KWYkCHWcU80w8JlgOGJ30mK2HIIK3ZcOQAXpWWFsMTyn3QJpuQ3wcKh/W+B
 +qIjqHTls6eEOr7vB/Zkf16W9MMrluyVcvlP4Mv0bvp5U3RwmX0Gjc1C8JXz0eD6TmRcg0FFwQk
 PPPWB11UIk3keal5ku
X-Received: by 2002:a5d:5d88:0:b0:4ef:e29:3975 with SMTP id
 ffacd0b85a97d-4effb7a5b69mr49066981f8f.8.1798740229124; 
 Thu, 31 Dec 2026 10:03:49 -0800 (PST)
Received: from rumirand-microsoft-surfacepro.lan
 (136.red-80-29-143.dynamicip.rima-tde.net. [80.29.143.136])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ef86d7efacsm71560516f8f.38.2026.12.31.10.03.48
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 31 Dec 2026 10:03:48 -0800 (PST)
From: =?UTF-8?q?Ram=C3=B3n=20Jes=C3=BAs=20Miranda?=
 <ramonjesusmiranda@gmail.com>
To: nicoangelodelacruz@gmail.com
Cc: robin.clark@oss.qualcomm.com, lumag@kernel.org, akhilpo@oss.qualcomm.com,
 konradybcio@kernel.org, sean@poorly.run, abhinav.kumar@linux.dev,
 jesszhan0024@gmail.com, marijn.suijten@somainline.org, airlied@gmail.com,
 simona@ffwll.ch, cwabbott0@gmail.com, linux-arm-msm@vger.kernel.org,
 dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org,
 linux-kernel@vger.kernel.org,
 =?UTF-8?q?Ram=C3=B3n=20Jes=C3=BAs=20Miranda?= <ramonjesusmiranda@gmail.com>
Subject: Re: [PATCH 2/4] drm/msm: free the crash state asynchronously
Date: Thu, 31 Dec 2026 19:03:36 +0100
Message-ID: <20261231180336.414962-1-ramonjesusmiranda@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261101175553.53746-3-nicoangelodelacruz@gmail.com>
References: <20261101175553.53746-1-nicoangelodelacruz@gmail.com>
 <20261101175553.53746-3-nicoangelodelacruz@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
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
X-Spam-Status: No, score=-4.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FORGED_GMAIL_RCVD,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Nov 02, 2026 at 01:55:51AM +0800, Nico Angelo Dela Cruz wrote:
> msm_gpu_devcoredump_free() then calls msm_gpu_crashstate_put(), which
> does mutex_lock(&gpu->lock) and so recursively takes a mutex the
> caller already holds.

I hit this deadlock in normal use, with devcoredump enabled, on a Surface
Pro 11 (X1E80100, Adreno X1-85) running 7.4. A game had used up the
memory and the GPU was reporting faults. The screen froze until a reboot:

  INFO: task irq/149-arm-smm:1149 blocked for more than 122 seconds.
   mutex_lock+0x50/0x68
   msm_gpu_devcoredump_free+0x24/0x60 [msm]
   devcd_dev_release+0x28/0x80
   device_release+0x44/0xf0
   kobject_put+0xb0/0x2c8
   put_device+0x1c/0x40
   dev_coredumpm_timeout+0x27c/0x2c8
   msm_gpu_crashstate_capture+0x3c0/0x4b8 [msm]
   msm_gpu_fault_crashstate_capture+0x148/0x1e0 [msm]
   adreno_fault_handler+0x218/0x2a0 [msm]
   a6xx_fault_handler+0x2e0/0x528 [msm]
   msm_gpu_fault_handler+0x84/0xf0 [msm]
   report_iommu_fault+0x44/0x130
   arm_smmu_context_fault+0xac/0x1a8
  INFO: task irq/149-arm-smm:1149 is blocked on a mutex likely owned by
  task irq/149-arm-smm:1149.

The trace goes through put_device(), so here it looks like device_add()
failed after devcd had been allocated. The kernel was reporting page
allocation failures at the time.

I saw it once. My kernel has local patches, but msm_gpu.c was unmodified.
I have not tested your patch. From reading the code, it covers this path
too, as the free callback no longer takes gpu->lock directly.

Is a new version of this series planned?

The trace was analysed with an AI assistant (Claude).
