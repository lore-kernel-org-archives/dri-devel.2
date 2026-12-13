Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 270D3606A334
	for <dri-devel@archiver.kernel.org>; Sun, 13 Dec 2026 02:15:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VAvV8Rap
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9ADB910F1E1;
	Sun, 13 Dec 2026 02:15:32 +0000 (UTC)
Received: from mail-pj1-f48.google.com (mail-pj1-f48.google.com
 [209.85.216.48])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 990D810F1DB
 for <dri-devel@lists.freedesktop.org>; Sun, 13 Dec 2026 02:15:25 +0000 (UTC)
Received: by mail-pj1-f48.google.com with SMTP id
 98e67ed59e1d1-3b567ae3d54so1269768a91.0
 for <dri-devel@lists.freedesktop.org>; Sat, 12 Dec 2026 18:15:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797128125; x=1797732925; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=KhuHuSD9Txn7esV1YCdHUZUb5SfbBiAX06ctA/Rjoqc=;
 b=VAvV8RapQeDZ6PQrbnRyO2DTzImw+kdli/NkBR/bFnO0TxWN6+vgctIelC9yAjl6gL
 WkeNh5/Uy+6VpXRHcCUbdXiNlXCmFVt21lo02cAim1HF0OBuBy3VvrToLU0qk1RA4tQl
 Q2jSAOla1bxA90yeu5g+9x/sJfvNZxN9LR4P67u7zHEnIQMCjymy7wFuL220a30PvpUt
 il1EhhNX3wg0Rg7VkyocSmeIiDoZP9DgtXd4fCHiysLOV8emrdZ8YqCtD3CeJiqUcs26
 qMORRYmbNaazbuu1MGLbCSzjNnT/a34TskmOM6c9sU/VWpgNusjsFeB4j2l+nJodxZ0P
 c8IQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797128125; x=1797732925;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=KhuHuSD9Txn7esV1YCdHUZUb5SfbBiAX06ctA/Rjoqc=;
 b=il9KMWaJtnNmVdlqyQVItPQpruOUVj1hxM45MO6Y/zYd8cThdWo9nXtJgKcCmfewfn
 /AOqkqCa0TpJ9ABhsOTzdjMzvOKF7jUNak1YVusQje4S/dEFAPDHQmCeCUpGd26tDA1G
 CUX1bqzr1D3+NEQYk7dLHghk2JSqzXfo6nLCXrXK6dbWW5F7rzt7VU/UyBTBMzkuV3hk
 dVrFaK+i/+EbAb55w/Esluv/pqcvIvWzFL90ckiULjIiYGs9nCw+PYAeCNe5yaDx6YQU
 Azpuk0HFnDN0eavKByYhTrPKxQTsI8HMzYwq0wZ2HInqFZvUmvNFiIqXlG9CAMXyEsUi
 dasQ==
X-Forwarded-Encrypted: i=1;
 AL+hErHgqPvNxkdoX31lv+HMmDq3WQstsZ989KyhOhl+ME63ow+3xzO8XDGxrTuPVo2oxQ7d5Y/VHs5DUDU=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHWt56IV+TDaYtRlXZkJXUf1gT3OZXBS6NNlEO96WN/XgGjId+z
 or0Ir5CFubD1ajRP9KOW9M2tivggcZU9RH87i97F/zFx6G4GRaGdCCg=
X-Gm-Gg: AZFdTZcY1Ym96n2ixRKJMR8TWZSSzkdTjTvhzjmtzA4qAUAdIwUEmm3csO2fS+Vs91Q
 1RNveiSsxBeZBo4mLG2bJzc2D4A+CztCBILC7Un8+/eUPH9Dro4ZL7EsrJZYLX30a+Gmo7MPrf6
 wUpeAbiIN9pQv38ANgEGtYLy6+dyuZjj4lPOilR/HXSb++GckMWeBrQ87RSUyBpHpT5+BGbNmCe
 q8SCgU6u9BBPHgQLZ0Zqp0etbVzAV+IpoPqjE9jeFtfwLrYFayyhmkbaNBL+aI5R3LrHuIYdnfc
 LkjADIL5uehAvHnYxp6Jph+uBNjvpdBpkYZEj+wr8CcD/+uAC0kZFzTy8Fd9QgPIQXxtnhiR+jw
 8aays6fQxN/bRdYvfeFPq0CZTeLKAZA40p0id64aKKwWv/++G1qAndY7EwM84ZurAUnGiKUDLX+
 UizhRN3OYnrY/1+UCar5ux1N+101JY+ADUerPQFh+etCqA1o4jB0HNtu4i3ez1kbUPjHuq21IUe
 ue2xZWDRaPIgUspoOUfopR4dlzltzGpvBSAyTuglcNhQVRt7BgQs5VNH0dkwqVPOAwqd/1cjIWb
 gXzdNpVimHC87cX3y9HO+izCqcgYa7YitLOy+MWUU6wW+0TSKd03iYbtX5SCoF0cJtw+
X-Received: by 2002:a17:90b:4acd:b0:3ac:7842:bd50 with SMTP id
 98e67ed59e1d1-3b8e0624563mr2597260a91.15.1797128124967; 
 Sat, 12 Dec 2026 18:15:24 -0800 (PST)
Received: from freddie-kane.lan ([71.212.222.246])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f4b3078d56sm10822585ad.13.2026.12.12.18.15.22
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 12 Dec 2026 18:15:23 -0800 (PST)
From: Burke Cates <burke.cates@gmail.com>
To: dmitry.baryshkov@oss.qualcomm.com
Cc: Rob Clark <robin.clark@oss.qualcomm.com>,
 Dmitry Baryshkov <lumag@kernel.org>,
 Abhinav Kumar <abhinav.kumar@linux.dev>,
 Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
 Marijn Suijten <marijn.suijten@somainline.org>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Antonino Maniscalco <antomani103@gmail.com>,
 Kalyan Thota <quic_kalyant@quicinc.com>,
 Federico Amedeo Izzo <federico@izzo.pro>,
 Helen Koike <helen.fornazier@gmail.com>,
 Vignesh Raman <vignesh.raman@collabora.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>,
 Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
 linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v5 03/10] drm/msm: release scanout framebuffers only after
 a vblank
Date: Sat, 12 Dec 2026 18:15:17 -0800
Message-ID: <20261213021517.1295531-1-burke.cates@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261024-fd-kms-fix-smmu-v5-3-a5b0b284aead@oss.qualcomm.com>
References: <20261024-fd-kms-fix-smmu-v5-0-a5b0b284aead@oss.qualcomm.com>
 <20261024-fd-kms-fix-smmu-v5-3-a5b0b284aead@oss.qualcomm.com>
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
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat, Oct 24, 2026 at 02:25:24AM +0300, Dmitry Baryshkov wrote:
> +	if (drm_vblank_work_schedule(&unpin->base,
> +				     drm_crtc_vblank_count(crtc) + 1, true) == 1)
> +		return true;

With patches 1-3 applied I still get SMMU read faults and visible
corruption when the compositor uses the legacy cursor ioctls. To
reproduce, with a single display:

  - from a text console, start Hyprland 0.57.2 with AQ_NO_ATOMIC=1 in
    the environment, so that it uses the legacy DRM interface
  - move the mouse around; I moved it over things that change the
    cursor shape, but plain moves should do

  arm-smmu 15000000.iommu: Unhandled context fault: fsr=0x402,
      iova=0x00019f00, fsynr=0x3d0023, cbfrsynra=0x1de0, cb=35

On an ASUS Zenbook A16 (UX3607OA, Glymur), with only the eDP panel
(2880x1800@120), about two minutes of this gave 728 faults in 22 frames.
A normal atomic session on the same boot, with the same mouse movement
for about as long, gave none.

This is Sashiko's second point on this patch: the async path in
msm_atomic_commit_tail() queues the unpin before the CTL flush. If a
vblank comes in between, the old cursor buffer is unmapped while the
display still reads it. One case from a trace, in ms relative to the
first fault:

  -4.01  msm_atomic_commit_tail_start, async=1
  -3.71  msm_crtc_queue_fb_unpin
  -3.59  vblank interrupt
  -3.20  msm_atomic_flush_commit
  -2.81  msm_gem_vma_unmap
   0.00  first of 128 faults, over 1.9 ms
   4.76  next vsync, where the new cursor takes effect

The trace covers 20 of the 22 frames, and all 20 had their buffer
unmapped before the vsync that latched the cursor update:

  - In 13, the flush came after the vblank interrupt, as above.
  - In 7, the flush came before the interrupt, but already after the
    vsync itself. The interrupt was handled 0.9-2.0 ms late, so the
    vblank count was still the old one when the unpin was queued.

In all, 21 of the 4747 unmaps from async commits were too early, and all
but one of them faulted. None of the 4005 from normal commits were. The
async number is that high because this compositor imports the cursor
buffer again for every update, so even a move retires the old one.

I also saw this with a USB-C monitor connected, on both displays.

This is v7.4-rc5 with out-of-tree Glymur patches. I don't have patches
4-10 or the KMS init series. From reading them, 4-10 don't change this
path, but I haven't tested that. I'm happy to test a v6.

AI coding assistants helped run these tests, analyse the trace and draft
this reply; the results are from the hardware runs.

Thanks,
Burke
