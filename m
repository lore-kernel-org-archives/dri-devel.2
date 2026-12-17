Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB899606A31D
	for <dri-devel@archiver.kernel.org>; Thu, 17 Dec 2026 15:18:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TNemvmS0
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 47EB811317B;
	Thu, 17 Dec 2026 15:18:25 +0000 (UTC)
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com
 [74.125.82.181])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2023E113187
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 15:18:19 +0000 (UTC)
Received: by mail-dy1-f181.google.com with SMTP id
 5a478bee46e88-33bb5afa736so104397eec.1
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 07:18:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797520698; x=1798125498; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :references:in-reply-to:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=CiSeVnfWx2l5C7HU4p9T4ecsn8AwS9QMgGlEEMaLoDY=;
 b=TNemvmS0hqpZbORYcYRasvFGfVnlSm+FURTR/wn+TUvUBWCXsGGFHvWgdlN+N/jemk
 FYOH0p/aIHmC5M5MDx1AuGAZeT9g3/PFaN6V7cn509rFg+qI0vi/31w//IXg2lys94Rj
 yMow2BpqT2x1AT04TKaDRuQs6SUnZXW1deA+txUi3/edcwu2gmvwH1Q/E9COJpb6+NjT
 fVjQeEXyEy9UXjkv7Fa3nTyXSEnwnETT/gNt2L3Soh1bgmddXHZmZq/jAjJq379ym616
 cbKKFWRbLnENelgqvkgoo4cUDczN7HASeKNFrrzKrpfTV0TZ5tA0WLrZiaXx0wRKRpAP
 a5dQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797520698; x=1798125498;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :references:in-reply-to:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=CiSeVnfWx2l5C7HU4p9T4ecsn8AwS9QMgGlEEMaLoDY=;
 b=L3JCi772wSGNU7EzuPjeAZ5u2OQHt7JbcAO54eZvisPbD71lYVOeU2fEaf10JdhZ/K
 2pbUNRgp/dbhAZIEV1yWIcl6aSNikfuuJQCD0QBThos9fnF+9v65nMwpeyKBLjPK2eaS
 ShQzvpEnL2CWA33JtEhmDIbakVo8wibWRO8yw5hc0/2g69c7DoUNbp+Rh8DOFKbgdqPR
 ydcnlssSho/MkZxJKx6ly1S6Sq4SBvP/UZqxhuOAxl8QiXA5Cwrq4tdL7zV7g1sUVoXH
 f14xmimtOMw+FmTJcLHNidBTbkScvBHpOg/ey1WHMKAampZ+Gxn6/+62N6Vp6aPtqlrS
 rRFQ==
X-Forwarded-Encrypted: i=1;
 AL+hErHAaZHEr7018mRBmmjNIHpOxJ3p9he3adKU9D3NFcC2E+4q+nY6Y5Jhr14ci8F3+I9qQ+2FSVZlyFg=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uEBdPKCdtRxO9gLP9EnfVkDW68aYNBf8M5r1ZmJflGVgYjNZpfn
 YG0sE5ewS9ACgkeyqgV63GxBPffo+s4bRNUc1GsCqW68E9PkWSL83CBS
X-Gm-Gg: AZFdTZccarHPNQs0w6p0+aawzFwsXwA9tQlXYr9tzrQ+ym+EORySrWaXMmjqxyLOqs+
 h8zCtC8QxZzeIf/BU9uElq0+90sP80ybnQZTIi5o8EB1OiSQf4HIH9jRpSeSTM20RTYD+7wlJ/G
 JEROxL3axSyH8cIdWQzTFQxEnKX5YJ8BaEufGMAAO28h16T4qCsDeXmsgz2gasnq2PWmY9b8mq8
 NQjN/vsDEZ0b0SgdF3ndre74ieQRKbnEYy0L4cr8ds0ddBEtlw9550Oihvme0DyVEADDIzO7PDT
 kWJHhFHoC+uliwibbMWsDyBFdjZ23wFL6M32TLbS9bJZDLFasM3zrFuxKKHT7uBXVdJxxcqXLoF
 pNx5z/ESaFv/l2DIMxXn2TS8+u8+simJkCBjerHBh8CuBAvF3a+I7uXF5tDMu//lb0R9/7pAcIq
 7uZ4FzclHH8XqsGp4jbCf6LPR4l6Hq0m7eYvor4MbYdA7p1b3uexUyS1nJVOKqLPZ+iI8UpbuT4
 ubYPVGN5JZYE7TOdg+bSEoZzszvmdYjks+JeJOiFZCvakXHm681qLS2+8lOqr+++Vi1ORsOaya5
 lY9LdcPPx9myNw8UzLDbcPdh1nhPzJS6l3Loz4bFtToowAI/6BX/GP2zCvIMTQBdgvU=
X-Received: by 2002:a05:7300:d810:b0:384:cea9:a109 with SMTP id
 5a478bee46e88-38a71e57aa6mr2294104eec.0.1797520698214; 
 Thu, 17 Dec 2026 07:18:18 -0800 (PST)
Received: from [127.0.0.1] ([204.152.208.132])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38a619ea61esm13386488eec.2.2026.12.17.07.18.16
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 17 Dec 2026 07:18:17 -0800 (PST)
From: Li Sheng <wirsbf@gmail.com>
To: =?UTF-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>,
 Alex Deucher <alexander.deucher@amd.com>
Cc: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org
Subject: Re: [PATCH] drm/amdgpu: fix list walk race in
 amdgpu_vm_lock_individual()
In-Reply-To: <ff592797-0167-4773-8823-9701d38e2f56@amd.com>
References: <20261217144831.848999-1-wirsbf@gmail.com>
 <ff592797-0167-4773-8823-9701d38e2f56@amd.com>
Date: Thu, 17 Dec 2026 23:18:07 +0800
Message-ID: <179752068724.884251.15696415319960384185@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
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
X-Spam-Status: No, score=-3.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/17/26 15:54, Christian König wrote:
> No it can't. That is the whole point of the algorithm used here.
>
> Prev either points to the unchangeable list head or a buffer which is locked.
>
> We still need to better handle userptrs, but that is WIP.

Agreed, prev itself is safe for non-userptr BOs, and my commit message
was misleading by mixing that in.

The problem is prev->next: after re-taking individual_lock the loop
assumes prev->next is still the bo_va we just locked. But between
spin_unlock() and drm_exec_prepare_obj() actually acquiring A's resv,
anybody holding A's resv (another VM validating the shared BO, or an
eviction) can move A off the idle list without the root PD:

  idle = [A, B, C], prev = &vm->individual.idle

  CPU0 (lock_individual)          CPU1
  bo_va = A
  spin_unlock(individual_lock)
                                  dma_resv_lock(A->resv)
                                  amdgpu_bo_move_notify(A)
                                    amdgpu_vm_bo_invalidate()
                                      list_move(A, &individual.needs_update)
                                  dma_resv_unlock(A->resv)
  drm_exec_prepare_obj(A)
  spin_lock(individual_lock)
  prev = prev->next               /* == B, not locked */

So B is skipped (never locked, no eviction fence), and prev now points
to an unlocked BO which can itself be moved onto needs_update later.

Minimal fix keeping your cursor approach:

-		prev = prev->next;
+		if (prev->next == &bo_va->base.vm_status)
+			prev = prev->next;

If that looks fine to you I'll send it as v2.

Regards,
Li Sheng
