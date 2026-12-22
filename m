Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA0BF606A33E
	for <dri-devel@archiver.kernel.org>; Tue, 22 Dec 2026 20:20:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yyX/Xg1k
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A148D10FC37;
	Tue, 22 Dec 2026 20:20:38 +0000 (UTC)
Received: from mail-yw1-f173.google.com (mail-yw1-f173.google.com
 [209.85.128.173])
 by gabe.freedesktop.org (Postfix) with ESMTPS id BE0C010F07B
 for <dri-devel@lists.freedesktop.org>; Tue, 22 Dec 2026 20:20:30 +0000 (UTC)
Received: by mail-yw1-f173.google.com with SMTP id
 00721157ae682-8b7e7436bbeso10660357b3.2
 for <dri-devel@lists.freedesktop.org>; Tue, 22 Dec 2026 12:20:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797970830; x=1798575630; darn=lists.freedesktop.org;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=xxRsW/Qdh0Zp5g0h8kMYhQLHhftyI+6MukUc6T3AWQE=;
 b=yyX/Xg1kFcOgGeQkkbwPWSM6eRcBnROzhPE647BuHjFuiv/z96+p9vrJ+A/Ok1ZadI
 Et8tvLYsBFeX04Use/19O7Sloshz5XPAXXo2NQhtGOAD8S5XCc/M8pEp9wJY6mVlDKlY
 3gFFf6+IPDA6OuF/1/UIR+6K4UN27e8J20VZo1eI22KaCg9yADRq2fxJ2IRuO9mRt9GH
 UuXsevo+WUPcQ5TI5yC/5+l/YIHeDYFAbZp0b1UrO7msySg21Cv7sRIfSdYjynvzhPk0
 gEvXoKZOiZMxPFZPqcp1Cl42Ob2eT4UU7juf/txWs483khp5hv4jyMNOrOlOhBuPW9L4
 nI+Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797970830; x=1798575630;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=xxRsW/Qdh0Zp5g0h8kMYhQLHhftyI+6MukUc6T3AWQE=;
 b=Wi8lmlCfyst0jt/ctOVNFEqbX11JszyjtSnz4yAVtw+OEVQF15UgzFvTqHJokxyjX7
 UvUnLbn/AasSHVKP+DFkPJuOR8TlgxphWk95npfjSQMpJ73Y9DyfwVOvw/v+Q6r2FOc0
 l1ZO16BiEx7J7wwpwHRMmdbGz/3AAILxm4hXBbGzRZhNzPanccrBRipd2CLveQ6aAFom
 SD7iXyIBbs2D0Ys3zR6b4tLok6CSOv5V5/z5d3FXPOgRaG16kylQZAJ+xtbQDS9p/qB0
 1laXA5hw3W+/A1YHeWRGToiC9MzpcPWzdwPmOYR+OC2bxsl/iVhqyKFqlEaYHp6W7uQU
 axRw==
X-Forwarded-Encrypted: i=1;
 AL+hErGSmL6mlnKzVech6cOaIFUjrAhqVmraawsglOkQILrInQvxUtfeVW3t7XawUKavN3k2pv0pQXAmlhs=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uECe9NuxQG3GN48/99BALF0ZFJGcQpC6l7dt4I0dLyRppV3sQ4Z
 lK9V08WdXi4L5rpnDcg0rRYl4c35Qngnu10meezYAPfx9koUBxFUo41d
X-Gm-Gg: AZFdTZeh79ALmxpVYJfl26JdXkZWbD0kKVmRajmZF32qXfznYq8uVa/OxTtjX6K/duD
 A7FQWYMvQWA6RfT+RPHxcwM8ErPCz1qlM+Gb/fcgsjTzXb8NSctXc8paPkVng8R3wWUyHfeQRLO
 JT02UQXFM3Q/BWA8sNG01penvCeOSY5LSIX1Qn0p9A/82SXjQBZNADmcbbPyKLYQAQVz8JnQ7Rp
 6C13qVBKsP/dhRiNicp5aeVnzC20ivFkyTL8/FBsFVvZtrIxUxgQXvKKsDdvQO41AU0cngW2ia4
 4+n9XqVmOYFZfwpGM2tx2rDbiwpMJXI5xyGIJ9ObW9+EK/hRtZD2Qfv8Av1u08P/ikEbfCndOQA
 Q+H3azpMU/WFIlPiPWfpGJztcEPAj6dYlsLyeG59DlKn8sTMKsLcezJFhRM4MzR0hlRfWOsH6cg
 7+HQ7bw7M2U3Y+9pSo69BFEFbXpeA4O4ZzgzSeo4176FJh/nwbHaEHvPfH1cGmG9s5CC94H9UXI
 UardvBTOY6Ot77F50gxKRHuTpnknsRT5FLuEQ9PXVChAwKZxotXKsm+uhUKk/P4srSFYyUqiMoO
 MqbdYGQRJkL+vz8Kc7rWVbDsrKEnp2TuqawdctcLX3fI5l8D8N/+Vcxjm8CnriAXJUgih56qdiq
 ZPZQDHmMk/h/jMiUf3SjIbCjsVc60T1orGwuNPyEZJsw182WfeaZQKLaZJ5+G1ME=
X-Received: by 2002:a05:690c:c115:b0:8b3:4b5d:b27e with SMTP id
 00721157ae682-8b9192e4586mr8634867b3.97.1797970829612; 
 Tue, 22 Dec 2026 12:20:29 -0800 (PST)
Received: from localhost ([2600:1702:7a90:6f9f:8bc4:8aec:108d:7a04])
 by smtp.gmail.com with ESMTPSA id
 956f58d0204a3-681e24219a8sm4071769d50.21.2026.12.22.12.20.28
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 22 Dec 2026 12:20:28 -0800 (PST)
Received: from [10.0.0.45] (wg-ocga2026 [203.0.113.45])
 by framework [203.0.113.13] (msmtpd) with ESMTP;
 Tue, 22 Dec 2026 15:20:27 -0500
From: Matt Turner <mattst88@gmail.com>
Subject: [PATCH RFC 0/5] parisc, drm/radeon: make GTT buffers coherent on
 PA-RISC
Date: Tue, 22 Dec 2026 15:20:26 -0500
Message-Id: <20261222-b4-parisc-radeon-coherency-v1-0-116577b78bd9@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDIyMD3SQT3YLEosziZN2ixJTU/Dzd5PyM1KLUvORKXRMDM5CyVFNzQxM
 loAEFRalpmRVgw6OVgtyclWJrawG75fe5cQAAAA==
X-Change-ID: 20261220-b4-parisc-radeon-coherency-4062026e5714
To: Alex Deucher <alexander.deucher@amd.com>, 
 =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>, 
 Helge Deller <deller@gmx.de>
Cc: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org, 
 linux-parisc@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Matt Turner <mattst88@gmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=3601; i=mattst88@gmail.com;
 h=from:subject:message-id; bh=CW2Cpb0P8aMqgaJvmaX6uxsKH32ohW1LeBDsmyxSGIU=;
 b=owGbwMvMwCW25rVmCc8sv+mMp9WSGLK1bnetCNu4h13d+pHeIb+s+df/P5LakvP1V+N71kfL2
 c6obXRL7pjIwiDGxWAppsgSt16RZVbbjqU+p6V/wcxhZQIZIi3SwAAELAx8uYl5pUY6Rnqm2oZ6
 hkCGjhEDF6cATHXnN4Y/HF36Nr88+w9Nm3/VXzY2vi1KZdLdMPmGd3VvNz/c9eKeDSPDSfHXvhk
 tLed6zmfpGjJEMN8ozBQTePfMq+bnHMva94d4AQ==
X-Developer-Key: i=mattst88@gmail.com; a=openpgp;
 fpr=3BB639E56F861FA2E86505690FDD682D974CA72A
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
X-Spam-Status: No, score=-14.7 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,RCVD_ILLEGAL_IP,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

With these patches, a Radeon HD 4650 AGP (RV730) works in my HP C8000
with Mesa's r600 driver. Without them, radeon fails its ring test.

On PA-RISC, DMA snoops the data cache at the address a page has in the
kernel's linear map. The caches on PA8800 and PA8900 are virtually
indexed, so if the CPU accesses the page through a vmap or a userspace
mapping, its data can be in cache lines that the GPU doesn't snoop. TTM
and radeon use both kinds of mapping for GTT buffers.

Patch 1 turns off write-combined GTT, because the GPU hangs on the first
draw with it. Patch 2 makes the kernel write the ring and IBs through
the linear map. Patches 3 and 4 flush the userspace mappings of every
GTT BO in a command stream. For BOs the GPU only reads, patch 5 flushes
only the pages userspace has written.

I'm posting this as an RFC because I'm not sure about the approach:

- Should this be in TTM or the DMA layer instead of radeon?
  ttm_bo_kmap() could return the linear map address for contiguous
  cached pages, and the flush could be an arch hook instead of an
  #ifdef CONFIG_PARISC.

- The flush happens only when a command stream is submitted. If
  userspace reads a BO while the GPU is still writing to it, the cache
  lines it loads go stale. Do we also need to flush before the CPU reads
  the results, for example after the GEM wait ioctl?

- Would it be better to map GTT BOs uncached into userspace on parisc?
  I haven't tried it, so I don't know what it costs.

- Patch 3 clears _PAGE_DIRTY under the PTE lock, but the TLB miss
  handlers don't take that lock unless CONFIG_TLB_PTLOCK=y. A miss on
  another CPU can leave a dirty TLB entry for a clean PTE, and we then
  miss a flush. Is that acceptable, or should this depend on
  CONFIG_TLB_PTLOCK? On the C8000 that option made no measurable
  difference with one thread, but TLB misses took 6 to 7 times as long
  with four threads in one process.

Userptr BOs and BOs mapped through a dma-buf are not flushed. Mesa's
r600 driver doesn't expose userptr on big-endian.

The series applies on its own, but a C8000 also needs "parisc: iommu:
fixes for large mappings and IOVA exhaustion", "drm/radeon: bug fixes
found on an HP C8000" and big-endian fixes for Mesa's r600 driver. With
those, my GPU reset series and a patch that clears new VRAM buffers, a
full piglit run had 11652 passes, 6 warnings and no failures. The
warnings are all from ext_framebuffer_multisample_blit_scaled. With only
patches 1 and 2 of this series, texwrap and fbo-generatemipmap-formats
fail.

I used Claude to write these patches.

Signed-off-by: Matt Turner <mattst88@gmail.com>
---
Matt Turner (5):
      drm: disable write-combined GTT memory on parisc
      drm/radeon: make ring and IB writes visible to the GPU on parisc
      parisc: add flush_mapping_user_aliases()
      drm/radeon: flush userspace aliases of GTT BOs in each command stream
      drm/radeon: flush only written pages of GPU-read GTT BOs

 arch/parisc/include/asm/cacheflush.h   |  3 ++
 arch/parisc/kernel/cache.c             | 65 +++++++++++++++++++++++++++++
 drivers/gpu/drm/radeon/radeon_cs.c     |  4 ++
 drivers/gpu/drm/radeon/radeon_object.c | 75 ++++++++++++++++++++++++++++++++--
 drivers/gpu/drm/radeon/radeon_object.h |  6 +++
 include/drm/drm_cache.h                |  8 ++++
 6 files changed, 157 insertions(+), 4 deletions(-)
---
base-commit: 1fe77ae4352dad3841cca7eba06b14d7e08d4147
change-id: 20261220-b4-parisc-radeon-coherency-4062026e5714

Best regards,
-- 
Matt Turner <mattst88@gmail.com>

