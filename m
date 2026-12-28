Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88523606A6A8
	for <dri-devel@archiver.kernel.org>; Mon, 28 Dec 2026 22:48:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=S7ulwXkn
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id CFD8F10F369;
	Mon, 28 Dec 2026 22:48:03 +0000 (UTC)
Received: from mail-pg1-f226.google.com (mail-pg1-f226.google.com
 [209.85.215.226])
 by gabe.freedesktop.org (Postfix) with ESMTPS id AE5A910F234
 for <dri-devel@lists.freedesktop.org>; Mon, 28 Dec 2026 22:47:56 +0000 (UTC)
Received: by mail-pg1-f226.google.com with SMTP id
 41be03b00d2f7-ce3cb325425so2239291a12.1
 for <dri-devel@lists.freedesktop.org>; Mon, 28 Dec 2026 14:47:56 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798498076; x=1799102876;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:dkim-signature:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=o9Zg1YF6+RMjyXd7dSjDNU/+Yn84TZ1fu6hXq6PXyII=;
 b=uMTql6yeRlWtqDPVFKuSjHoIoIL6Swgc3YToE9jNOl0A1i6cIncofwmNivp4lUtR8P
 KMuFq14A9SumiDOMFvzAPzQsqQ+7KSRhFhZ5u3VK0gHnMSO2CNjJ8JxxA1dQpb6omXlX
 RaEEBvAGW5nOuOsgXgvJ9oTq/bwVfVLbatvFpzSwkOgvgwr7xaZf7K3eWJGQqugjmVPy
 WBiIkM0pXJ0I5/wWpd8qF4/92kLduW9F3/49IUzDIHEdFJBj3972AnXTi0Njm2jZzIg/
 Ai+A8KINIdVKisdVsp8v8kYQ2lLqu5Fjo3gl53S59mbA53Ltspv5s9wxPXtiYqT/6tvZ
 FiUQ==
X-Gm-Message-State: AB4q+uETGh0n4sL562B2seFuLRJ2NGevcLoTSyqxxmwok+SFRFAEhGu/
 mb1Ipa95UockKvXbYBA9rgUdi00GPSrBnkszuq7eU+CFwtt3Y5SUPKWEPPhLzNmSrg/hWFHPAoR
 zJ05Hb5g7QuZVFCzUBKfTdGrrt0/S0HcdpkOiZkngaBhWhUbcYOxxi/TQ3t+/z43zmKlXVafI/8
 v0GYb3C+k3xWJ9ZNvHgBjqui4ZIPUpgKHqGIk9D67qn3vB5wh8Jakd+ZfxEeCsz2fTVgeCGdJos
 HCJEYLDNj3r6nw+HFC9
X-Gm-Gg: AZFdTZcN6ydUIolF89lVH5ZwNONbaeZG7MMRh3s/IzKFHRGqlqLw7kXavbEtob5IS18
 6TI0roUOQ/qbCKiqkQP2g/SqmV5wyjw/XjbH8oKheQJ3JcrXU0xb5pZwpXyXl/eNoKD6hGahStp
 mQemSdrtK9jy5szy22dnf0mcDABf8+Vyoyt8nR1zoceJ0rccQRtTJ1FF5r0WLgRgbXYmqiLbP6P
 3hiPKJN31/zQ9t0xGDkuHZ7KlsrTTbrMEZr6SfuKYRosF9Nn68rvgCAXPKXGEHpw2+Up6A8iaan
 d4g1CKEJfycQ1JEDg4xOZTMw/Iv/4ylZf1ybEaKyDdq2+yhZLZrOdCN7JiwdE/pQ9bzW93NHAs6
 yBa2++P3AoFzwW3HYFR/g3twcNZPDucVrUtpU2LlosCsuaD3r7thXOQgl1M34X+o6B4msyu7WdJ
 aA5tLL5L8B2rvyEtlPgqaai7rkTgRB7RIkJpKg+5HT
X-Received: by 2002:a17:90b:2807:b0:3bb:730b:45b5 with SMTP id
 98e67ed59e1d1-3bbbb48dd7cmr15789633a91.33.1798498076048; 
 Mon, 28 Dec 2026 14:47:56 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com
 (address-144-49-247-0.dlp.protect.broadcom.com. [144.49.247.0])
 by smtp-relay.gmail.com with ESMTPS id
 98e67ed59e1d1-3b9c4275ddbsm9968876a91.2.2026.12.28.14.47.55
 for <dri-devel@lists.freedesktop.org>
 (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
 Mon, 28 Dec 2026 14:47:56 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-qt1-f198.google.com with SMTP id
 d75a77b69052e-560811986c2so41790851cf.1
 for <dri-devel@lists.freedesktop.org>; Mon, 28 Dec 2026 14:47:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=broadcom.com; s=google; t=1798498074; x=1799102874;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=o9Zg1YF6+RMjyXd7dSjDNU/+Yn84TZ1fu6hXq6PXyII=;
 b=S7ulwXkn2zpp1qZG8ZOmE3gPxpI9Xz+LLlpsYk5JgoMD+IHibHAegC5LPshHpftE8y
 L6rws7FfrjokZnS32/HwlFcUEqF1xdXeC6XnQTX//c3tTRcTv6Aw+Od+BhNpCcmHe88k
 hsyElhVNbVikp74M/yyue/gbgkkyGDE+9Lt3w=
X-Received: by 2002:ac8:5cd2:0:b0:562:3e8b:2057 with SMTP id
 d75a77b69052e-5623e8b2200mr60164681cf.0.1798498074328; 
 Mon, 28 Dec 2026 14:47:54 -0800 (PST)
X-Received: by 2002:ac8:5cd2:0:b0:562:3e8b:2057 with SMTP id
 d75a77b69052e-5623e8b2200mr60164441cf.0.1798498073901; 
 Mon, 28 Dec 2026 14:47:53 -0800 (PST)
Received: from vertex.localdomain
 (pool-173-49-113-140.phlapa.fios.verizon.net. [173.49.113.140])
 by smtp.gmail.com with ESMTPSA id
 d75a77b69052e-5623f78a111sm23376981cf.14.2026.12.28.14.47.51
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 28 Dec 2026 14:47:52 -0800 (PST)
From: Zack Rusin <zack.rusin@broadcom.com>
To: dri-devel@lists.freedesktop.org
Cc: bcm-kernel-feedback-list@broadcom.com, linux-kernel@vger.kernel.org,
 Martin Minkus <martin.minkus@gmail.com>,
 Zack Rusin <zack.rusin@broadcom.com>
Subject: [PATCH 0/3] drm/vmwgfx: Don't let the device write into the next
 kernel after a kexec
Date: Mon, 28 Dec 2026 17:47:44 -0500
Message-ID: <20261228224747.1196706-1-zack.rusin@broadcom.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e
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
X-Spam-Status: No, score=-14.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

A kexec doesn't reset the SVGA device, so it keeps using the previous
kernel's object tables and can write into memory that the next kernel
owns. Martin Minkus reported this and tracked it down to the screen
target table being reset when the next kernel's vmwgfx unhides the
display [1].

Patch 1 resets the device on probe if it's still configured, which also
covers a crash kexec as long as the next kernel has the fix. Patch 3
stops the device in a kexec-only shutdown callback, so the next kernel
doesn't need the fix at all. Patch 2 fixes a FIFO space check that
would otherwise spin forever once the device is stopped. Backporting
patch 3 to kernels older than v7.4 also needs 14c73a2b061e ("kexec: Add
helper to report an active kexec reboot").

[1] https://lore.kernel.org/r/20261222222511.3490860-1-martin.minkus@gmail.com

Zack Rusin (3):
  drm/vmwgfx: Reset the device on probe if it is still configured
  drm/vmwgfx: Fix the FIFO space check once the FIFO has wrapped
  drm/vmwgfx: Stop the device before a kexec

 drivers/gpu/drm/vmwgfx/vmwgfx_cmd.c    |  4 ++
 drivers/gpu/drm/vmwgfx/vmwgfx_cmdbuf.c | 75 ++++++++++++++++++++++++++
 drivers/gpu/drm/vmwgfx/vmwgfx_drv.c    | 53 ++++++++++++++++++
 drivers/gpu/drm/vmwgfx/vmwgfx_drv.h    |  4 ++
 drivers/gpu/drm/vmwgfx/vmwgfx_fence.c  | 70 +++++++++++++++++++++++-
 drivers/gpu/drm/vmwgfx/vmwgfx_fence.h  |  6 +++
 drivers/gpu/drm/vmwgfx/vmwgfx_irq.c    | 41 +++++++++++++-
 7 files changed, 251 insertions(+), 2 deletions(-)

-- 
2.53.0

