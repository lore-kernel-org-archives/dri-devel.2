Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 258C2606A31A
	for <dri-devel@archiver.kernel.org>; Sat, 26 Dec 2026 11:48:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WtEmkhsF
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 78AF910E318;
	Sat, 26 Dec 2026 11:48:53 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1F96410E0EE
 for <dri-devel@lists.freedesktop.org>; Sat, 26 Dec 2026 11:48:31 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 082104101B;
 Sat, 26 Dec 2026 11:48:31 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1798285710;
 b=EEtU38vuQcbT00Q3+JKfzvhxYeWvpUvIfr7oqx/922GZ/3IAZCfi/wEhdvAd+o3q8Sor
 dknRomb3nQyV8pcakKjG40ZmDqcjVVUrTenTuSrbz+tYFmdfU/FD+rSmAxDt0JeMo54V8
 e04xYoVe4+cV2ohfacuwcuCJjCnTqx9JhKOe2nghPWWpGh4EexmUeYPle7E+1m6asCYOy
 icSnlZiBR3quF6sxJyF8ZfITxnePLZdXYctayrHlwHxE9ECSYB4WbLvle5RFRNy16MMY5
 Piz/f65O9vHDWue2G/Zk4v6h0HVEAhJRW7K7glGhzfUyOSb+l23prr3lsdrfSnCnhbw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1798285710;
 h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To;
 bh=7lyQk5WHYT5rHvq8pQUrYHnYjRTLcZ9aogF8z5Ne+dw=;
 b=M7OMup0rdDcNJdk+RfnkAMVVqSPCkwiyxUbaHq8veL2W2QDdckKVhOpFCB9YvNyZ84to
 3wEijiXdy2nIUlaQQhkFzTEePJQ3BORM5ru593LScRd4VoLJk2b+b82vQeZTBg6kxLJsw
 rnHUzUiJZCopsKTpREAQn2PMG/QS8vQOPIoCEW7oPpIw/s/Mm2qzZSCiO987u+kC6zFd1
 oNmNKkVVNZdfCIUL3sbNXEy8kTZ8w1LtBRkvUzBBvswi9MVEeMdjYGjhqlRYP1NICUcCh
 fLQTI0IoHOdGrxI6CZ9cq5Urwist+azK+uCmB7vB6e+ZdYhbYooCP5an+lc3CUwnctQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 75E061F000DA;
 Sat, 26 Dec 2026 11:48:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798285710;
 bh=7lyQk5WHYT5rHvq8pQUrYHnYjRTLcZ9aogF8z5Ne+dw=;
 h=From:Subject:Date:To:Cc:Reply-To;
 b=WtEmkhsF5He2utAyVBIyCYBjPF50Z7u3bcQ3m9zromGIhawpKAiKoc9hSoAHFql+u
 YsCakCz1M3DSrpFI+Y2bXz55DTWrZ5UYDN+qrIXEghhSRc3nkaqBtSEa83RLPf10Hn
 WUM7trTG7gkM5rm9o8znbwxohxgCCgKIMqWeHC04lLN1Y7OqnUNlQCT8VtgBC91Bwv
 AK6evcLA7za6CiPUgT7F5SGT5UGBE7+gMhVnaDW6PCwt9iXsESYycRuWhR/cwLKWWn
 sgUtJ6PpYdGjZ7ajfdx63x3cn6+fycdrt4Klm1uAqZiw+tYvFZlZCvKTBgO267dcDR
 apgQuWTRXgL7w==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 019EA57BE6;
 Sat, 26 Dec 2026 11:48:30 +0000 (UTC)
From: Jiang Tianyou via B4 Relay <devnull+jiangtianyou189.gmail.com@kernel.org>
Subject: [PATCH 0/2] drm/exynos: dpi: Fix panel_node leak and panel ref
 lifetime
Date: Sat, 26 Dec 2026 11:48:28 +0000
Message-Id: <20261226-drm-exynos-dpi-lifecycle-v1-0-caa6323f5202@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/y2NWw6CMBQFt0Lut01oKS1hK4aPPm71Gh7agoEQ9
 m4VPyeZM2eHhJEwQVvsEPFNiaYxA78U4O5mvCEjnxlEKRQXQjEfB4brNk6J+SexngK6zfXIGsE
 rJW3NVR0gz58RA62/9LU7OS32gW7+9v5GxNeSP+dTA2sSMjcNA81tUTphnUatQ2NkPq+98qbSp
 pRNpoDae2lRSOiO4wPt0if/yAAAAA==
X-Change-ID: 20261226-drm-exynos-dpi-lifecycle-821364b5165f
To: sw0312.kim@samsung.com, krzk@kernel.org, inki.dae@samsung.com, 
 airlied@gmail.com, simona@ffwll.ch, alim.akhtar@samsung.com
Cc: dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-samsung-soc@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798285709; l=963;
 i=jiangtianyou189@gmail.com; s=default; h=from:subject:message-id;
 bh=28sCn+u/91Ec5vi1pZdJEMJX0pr2coOmGi7F2yFX9yE=;
 b=iqhS8GXDI6iIwYGAbp+Ye0+DP7TMXTSxmwOVx5nMfETkLC4eXTQvn5sL4Ncemun6IA7AZL3E1
 b+oRP00RQ4xCTSBt5H2mTkXupXf/uCGBst6v0XD/Ds7yDoP1xrv7DS9
X-Developer-Key: i=jiangtianyou189@gmail.com; a=ed25519;
 pk=4uLehdKTyYvyZDq7e33C2k5cY7Jo95krjI//yU5NOKo=
X-Endpoint-Received: by B4 Relay for jiangtianyou189@gmail.com/default with
 auth_id=1914
X-Original-From: Jiang Tianyou <jiangtianyou189@gmail.com>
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
Reply-To: jiangtianyou189@gmail.com
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-17.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,FREEMAIL_REPLYTO_END_DIGIT,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Two resource-lifetime fixes in drivers/gpu/drm/exynos/exynos_drm_dpi.c:

1. Release ctx->panel_node with of_node_put() on all exit paths of
   exynos_dpi_probe().
2. Tie the ctx->panel reference acquired in exynos_dpi_probe() to the
   device lifetime via devm_add_action_or_reset() instead of releasing
   it during component unbind in exynos_dpi_remove().

Testing:
- Compile-tested only on v7.4-rc7 (arm64 W=1 KCFLAGS=-Werror).

Signed-off-by: Jiang Tianyou <jiangtianyou189@gmail.com>
---
Jiang Tianyou (2):
      drm/exynos: dpi: Fix OF node refcount leak for panel_node
      drm/exynos: dpi: Tie panel reference lifetime to device probe

 drivers/gpu/drm/exynos/exynos_drm_dpi.c | 17 ++++++++++++++---
 1 file changed, 14 insertions(+), 3 deletions(-)
---
base-commit: 0c2bc7e77f8a46125d6da37a048612fe7dd4be24
change-id: 20261226-drm-exynos-dpi-lifecycle-821364b5165f

Best regards,
--  
Jiang Tianyou <jiangtianyou189@gmail.com>


