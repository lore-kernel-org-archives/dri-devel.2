Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 157AC606A31F
	for <dri-devel@archiver.kernel.org>; Thu, 24 Dec 2026 03:29:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=StZOe9Eb
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 40D6410E6C2;
	Thu, 24 Dec 2026 03:29:36 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id F159F10E6C2
 for <dri-devel@lists.freedesktop.org>; Thu, 24 Dec 2026 03:29:29 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 922D64145A;
 Thu, 24 Dec 2026 03:29:29 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1798082969;
 b=cQM8rXghNDuMudnI1kwqGsocPa8cTW1jF1Xl3d8dSvtisAu3e+5hkP2eW1+PmWxymQ9d
 u5oVM/bsAXaxIpVBz+TJJ6JiO7A/YfqMHpeLIAbybdG4R1329CY1ZquUGET6nuXthxxMS
 OMwJMTclgw6+Zxjl4TEBY+FTCmrL6l5W6pJAQaNQ0tKVJ+hbKq6wGsD/aeYhUJ07UqEBf
 5Oc6TVimIoXVnrvuuxUAXlUwgIgp9MMFIqIymbdBAzzGEzp3LFVst/DGERdDGKIJKyJ3x
 thy7OLPwlZ/ON2wRQPOX7ynmTzzXubNgbBgdd1QXGElODuM9nPGPDvfn5ryyL7+miRw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1798082969;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To:Content-Transfer-Encoding;
 bh=+YBWrnrJzHzu0xxlmgk5Vt7fmCi5oFLBPP6CTgWX9Hc=;
 b=Jc1wqr1ffJaGpFVCDdn+xYwiW52BYE+QsrLbMS0V9Itb1ibv1rvPWGwCvY+ctG2hcN1G
 l8aTXqUE5at88ptzUFBTHF9UtwPIgKcsy2m+4MjPToO7+Km1kkSLeYeESwv6uUU2Sc92D
 JkTEm2pDf3G20GuB8SBVSasMcNR9A54wLq/pgR0NT08HYzOhwRGgbOYkkhBeZyL/xhjTz
 qn01B8JhJeO8UycAWAOWNtN59ZHLFPn6wE/bDbtwZxFxCLEJ+2nMmr+PGx/O1RYxhGPj3
 RzBjNdr/b8pKcAt8p7IEvt5Gq+x7Oj/xZNosGfo9+oof6SNKGcEwHLmfTjkh8J7RvmA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id F29C11F000D9;
 Thu, 24 Dec 2026 03:29:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798082969;
 bh=+YBWrnrJzHzu0xxlmgk5Vt7fmCi5oFLBPP6CTgWX9Hc=;
 h=From:Date:Subject:To:Cc:Reply-To;
 b=StZOe9Eb6XxsT+pg144ONmSzmkyepj8aNCQiMVyZJ1+yD/MNCxb8OIr1LzOz2InLh
 Py1CHgnFnmaWcN4bKyvxYMBit6bP6x6sQT9SSUHtKOXEMlLj412HB4aa46OTsmP1r8
 g7XxekbKcWwtjoMMEOODGEpmoxr+nWzJux58HFhGLqNKB2YB/WC/ZjXU4qFHT7YYOT
 K0F7E2M12johAxsQVOVOzRuKDolNvnxf+x/66+zRu/r618wGYULBKVR+h2n3g7z2de
 myVESZ3DCusYxuIZf6fUHy5cvIEqE64WFfDay+t3VjhZoXg8aYg3jiql1BB2YjDIun
 tgjkeA2qEOnNQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 82E24572E9;
 Thu, 24 Dec 2026 03:29:28 +0000 (UTC)
From: Erik Peterson via B4 Relay <devnull+emcp.enser.io@kernel.org>
Date: Thu, 24 Dec 2026 03:29:15 +0000
Subject: [PATCH v2] drm/tegra: dc: Drop the bandwidth of planes detached
 along with the CRTC
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261224-b4-tegra-dc-bw-detached-planes-v2-1-5696cf072d10@enser.io>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/42PQQ6CMBBFr0K6dpRpUYkr72FYtNMRakwhbUUM4
 e5SvIDLN/l5/88sIgfHUVyKWQQeXXS9X0HuCkGd9i2DsysLWcoTopRgKkjcBg2WwLzBctLUsYX
 hqT1HOJ6VrrWqbClJrJIh8N1NW8Gt+XF8mQdTytacMDoymKA9dfmU8eB5SrBVSok51LmY+vDZZ
 o6YZX8vGhEQuEYmUkilwiv79em960WzLMsXNjg9SwIBAAA=
X-Change-ID: 20261122-b4-tegra-dc-bw-detached-planes-573a8a34d02c
To: Thierry Reding <thierry.reding@kernel.org>, 
 Mikko Perttunen <mperttunen@nvidia.com>
Cc: David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Jonathan Hunter <jonathanh@nvidia.com>, Dmitry Osipenko <digetx@gmail.com>, 
 dri-devel@lists.freedesktop.org, linux-tegra@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Erik Peterson <emcp@enser.io>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798082968; l=2595;
 i=emcp@enser.io; s=ultron; h=from:subject:message-id;
 bh=uhfiSJJkXw9rJ5r4ifX9JkNjafiU7BcijiCKvV+1jVg=;
 b=oX9QRxiIpAsM+eHVpyC6CJlIvtEoYZVrhZY37c2ZOnTchMW2KphRIKexp+qYEkeab5XgqnRf5
 MHb2wTqfmRSBd+BIrwJTb24xcLbnFAYzwgiriwHzI5X8b9be/5wutAQ
X-Developer-Key: i=emcp@enser.io; a=ed25519;
 pk=5sG48Lul+Vn7OzXu3VZrCWk5uvEFPYMXYnAV0TZR/tY=
X-Endpoint-Received: by B4 Relay for emcp@enser.io/ultron with auth_id=1598
X-Original-From: Erik Peterson <emcp@enser.io>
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
Reply-To: emcp@enser.io
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-20.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Erik Peterson <emcp@enser.io>

When a CRTC is disabled, tegra_crtc_update_memory_bandwidth() removes
the bandwidth requests of the planes in the new CRTC state's plane_mask
and returns early. That covers DPMS off, which leaves the planes
attached. Userspace may instead disable the CRTC and detach its planes
in the same commit, as wlroots-based compositors do when they turn an
output off. The new plane_mask is then empty, nothing is removed, and
the planes keep their requests while nothing is scanned out.

On a Tegra Note 7 (Tegra114) under sway with the output off, dc0 still
requests 245760 kB/s average and 1098832 kB/s peak from the memory
controller, and the EMC does not go below 102 MHz.

Walk the planes in the old CRTC state's plane_mask instead. For DPMS
off the old and new masks are the same.

Fixes: 04d5d5df9df7 ("drm/tegra: dc: Support memory bandwidth management")
Signed-off-by: Erik Peterson <emcp@enser.io>
---
Tested on a Tegra Note 7 (Tegra114) under sway with next-20261218 plus
pending Tegra114 patches and other Tegra Note 7 fixes, with and without
this patch. With it, the request is 0 while the output is off and
returns when the output is turned on, and the EMC goes down to 12 MHz.
Other Tegra generations were not tested.
---
Changes in v2:
- Code comment no longer names a compositor
- Changelog: figures measured on linux-next
- Tested on linux-next; the test notes are below the --- line
- Link to v1: https://lore.kernel.org/r/20261122-b4-tegra-dc-bw-detached-planes-v1-1-e81ecc31c031@enser.io
---
 drivers/gpu/drm/tegra/dc.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/tegra/dc.c b/drivers/gpu/drm/tegra/dc.c
index c9df14544ced..80e04c51f478 100644
--- a/drivers/gpu/drm/tegra/dc.c
+++ b/drivers/gpu/drm/tegra/dc.c
@@ -2127,9 +2127,11 @@ tegra_crtc_update_memory_bandwidth(struct drm_crtc *crtc,
 		/*
 		 * When CRTC is disabled on DPMS, the state of attached planes
 		 * is kept unchanged. Hence we need to enforce removal of the
-		 * bandwidths from the ICC paths.
+		 * bandwidths from the ICC paths. Planes may also be detached
+		 * in the same commit, so walk the old state's plane mask.
 		 */
-		drm_atomic_crtc_for_each_plane(plane, crtc) {
+		drm_for_each_plane_mask(plane, crtc->dev,
+					old_crtc_state->plane_mask) {
 			tegra = to_tegra_plane(plane);
 
 			icc_set_bw(tegra->icc_mem, 0, 0);

---
base-commit: 742bc5bf1c12d4ca86de3d45fc3347781332dd54
change-id: 20261122-b4-tegra-dc-bw-detached-planes-573a8a34d02c

Best regards,
--  
Erik Peterson <emcp@enser.io>


