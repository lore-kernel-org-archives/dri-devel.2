Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86F60606A31A
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 18:33:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WUAc4tUh
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id F0CBA10E3E1;
	Fri, 11 Dec 2026 18:33:51 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C7F7010E3E1;
 Fri, 11 Dec 2026 18:33:45 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 2194D60DA5;
 Fri, 11 Dec 2026 18:33:45 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1797014024;
 b=VicQzoj/oFi2VXEfLpuLOXbUC4z7Jtsi0hGAal0En5HDaRPsbO1T+8b+SFf7/t4ChzU/
 jYrA+QeZEIs8g4tGrMj8PhB4ps8wCAWItBxZ6rHDvKmTEc3o8wDL2XJmnMBJzWMZAkhsi
 zvjROvCGOeMZDR2fGZ4lq1wloCB4wK1l8ZtT/iOew/cirZqmQwncz/NNSkaJgU7t2/qA4
 fP+3NUWkSfs1XddYQoOOhLn7spOgTAWETspjK4H6vVudh3Duz5JETwRuUHcPdkfe+Q+MQ
 AZMir0Fp9D1IGL0LDA8vAVUqzfhVXe/e5WzwVVKId8N4YtyQxSfhv8fHKAe2qcpkB/w==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1797014024;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To:Content-Transfer-Encoding;
 bh=1m+rGpGzRaE0pJ2Rpq4a6FeURlkKO5yWIQm2/Qb066I=;
 b=yOpJAeQQjxjUAtNXjqbs12m/zZLx1f3bLiBfp7pJ/P7wcHlMTCc73LX87MC3YZrtuva7
 PQZENLzaQR3UHnVFA/RBc7+zOj/Kab9R4jGhNQI4ocPRS05j+WBzS/p3mYj1YC+eVCSXv
 rFxYDcBPJm6u37TTAAX4M/V5Ucr6kMXJ5d8izK2ZGMqenrLY0qaDs8F/Wk+sQ7hHdbfWK
 Pgpq8RfWvpGsWB4YLREcTYs+aao7ra962VLMRhbbl1TZvlbmp/kNDBomPNK2jBNh+GJbt
 xli6lBSOA20NJmWlLWL2ZCutg8M7iUkNCjeSJTGc6qzRrW0KmY9rSHiQRIKoHcOTHJA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 0BBA91F01562;
 Fri, 11 Dec 2026 18:33:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797014024;
 bh=1m+rGpGzRaE0pJ2Rpq4a6FeURlkKO5yWIQm2/Qb066I=;
 h=From:Date:Subject:To:Cc:Reply-To;
 b=WUAc4tUhtc3nuqNZ/sExQVDk2EgE0xbjA3Pjc/i3qKfn4fHPQFeGwIF8KG4/3Kq8d
 XcR5A/Py2rbofltlHsPXwgRe50uB3s3Q3j8Rnpkg9h5JJ5f0mNr0VymaYGSnxkl1pu
 dQ7/u3bCspauCl5mA6o7/ttWn82Bb4Z8cin7kM1Ppk66nxE8AhmoSRCrK265uAOEzm
 LDpZ2b8O5tORQQQ9ALSxBWwTnZ6PgmczIOK4/PXKoE+TlHxO186fHpWdnB0xYKTH5O
 lbx4oOW6/fz+5rk+rjJSg7X4DuK38f4WhQ+Y8gEn8XcGsO1pM2b1ndRsTzMC3Hw2mA
 u1quWFGFKe99g==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 5D83A52994;
 Fri, 11 Dec 2026 18:33:43 +0000 (UTC)
From: Quinn Valencia Cecil via B4 Relay <devnull+qnncecil.gmail.com@kernel.org>
Date: Fri, 11 Dec 2026 12:33:41 -0600
Subject: [PATCH] drm/vblank: Fix vblank count jumps from early restore
 timestamps
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261211-vblank-restore-signed-v1-1-577106b6ecd7@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yWMSw6DMAwFr4K8rlWCVAS9StVFPgbcT4JsQJUQd
 2/SLufpzeygJEwK12oHoY2VU8xgThX4ycaRkENmaOqmNY0xuLmXjU8U0iUJofIYKeDQkWl7d6m
 70EN2Z6GBP7/u7f5nXd2D/FJi5eGsEjqx0U9lSsIjx3OQNy48w3F8AeLv/wyaAAAA
X-Change-ID: 20261211-vblank-restore-signed-f8e169b508d9
To: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Cc: =?utf-8?q?Ville_Syrj=C3=A4l=C3=A4?= <ville.syrjala@linux.intel.com>, 
 Jani Nikula <jani.nikula@linux.intel.com>, 
 Aaron Erhardt <aer@tuxedocomputers.com>, 
 Werner Sembach <wse@tuxedocomputers.com>, intel-gfx@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org, 
 stable@vger.kernel.org, Quinn Valencia Cecil <qnncecil@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797014023; l=4785;
 i=qnncecil@gmail.com; s=20261211; h=from:subject:message-id;
 bh=dxMWFyoxcRtH9Y0ILI9xvQZSNv7/Va03ilCWTxg22e8=;
 b=4GnLs/X+fy1CcpVTTo45530q8y+MAIYXuz1CkZ7fpMITgucL9EFvt8WGMw0Tj07qtlMWX6Gmr
 SF6ficctFGDAODdIdYYzKD83Mzzc/ZYOQiERUqOJjBRmzyAyJJEVse1
X-Developer-Key: i=qnncecil@gmail.com; a=ed25519;
 pk=8XBmUGk294cORClB3MXLETF1hYW2BweN2ETCto6fNBU=
X-Endpoint-Received: by B4 Relay for qnncecil@gmail.com/20261211 with
 auth_id=1845
X-Original-From: Quinn Valencia Cecil <qnncecil@gmail.com>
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
Reply-To: qnncecil@gmail.com
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Quinn Valencia Cecil <qnncecil@gmail.com>

drm_vblank_restore() estimates how many vblanks were missed while vblank
interrupts were off from the difference between the current vblank
timestamp and the last recorded one. That difference is kept in a u64,
so a negative value wraps around and DIV_ROUND_CLOSEST_ULL() turns it
into a huge frame count. The vblank counter then jumps forward by
billions of frames (e.g. 2875957030 at 165 Hz).

A negative difference happens on Intel hardware with PSR. When PSR stops
the timing generator, the scanline counter stalls and then jumps back to
just before the start of active. The last timestamp, sampled just after
vblank, gets adjusted forward to the next start of active, while the one
sampled when vblank is enabled again gets adjusted backwards to the
previous start of active. The difference can be almost a full frame
negative.

Userspace waiting for a specific vblank, such as the X server's Present
extension under a compositor with vsync, then never gets its event
because the counter has jumped far past the target, and the display
freezes.

Do the division signed. A result of -1 is expected in the case above and
means no vblanks were missed. Anything more negative is unexpected, so
warn once and treat it as 0 as well.

Fixes: d0bb96b4be69 ("drm/vblank: Restoring vblank counts after device PM events.")
Reported-by: Aaron Erhardt <aer@tuxedocomputers.com>
Closes: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/15621
Suggested-by: Ville Syrjälä <ville.syrjala@linux.intel.com>
Cc: stable@vger.kernel.org
Signed-off-by: Quinn Valencia Cecil <qnncecil@gmail.com>
---
Some background on how I got here. picom (with vsync) kept freezing on
my Arrow Lake laptop (165 Hz eDP, PSR1), often within minutes of normal
use. It was always stuck waiting for a Present completion event, and it
turned out the eDP vblank counter had jumped forward by about 2.9
billion frames, so the MSC the X server was waiting for never came.

Tracing drm_vblank_restore() showed that the timestamp taken when vblank
interrupts were turned back on was sometimes almost a full frame earlier
than the last stored one. Every time, the scanline read back at that
moment was 1199, one line before active on this 1200-line panel, and it
only happened with PSR1 active. Ville explained why in the issue: PSR
stops the timing generator and the scanline counter jumps back to just
before active, so the new timestamp lands on the previous start of
active. With the difference stored in a u64, that small negative number
turned into a huge frame count.

Aaron sent an earlier patch that warned on any negative diff:
https://lore.kernel.org/lkml/20260108165139.1381835-1-aer@tuxedocomputers.com/
Now that we know where the -1 comes from, Ville suggested doing the
division signed, treating -1 as 0 and only warning on anything more
negative, which is what this patch does.

With it I've had no jumps and no WARN over several hours of use, an
overnight suspend and docking. An earlier version of the fix also ran
four days without a jump.

I used Claude to help with the analysis and the patch; I reviewed and
tested everything myself.
---
 drivers/gpu/drm/drm_vblank.c | 21 ++++++++++++++++++---
 1 file changed, 18 insertions(+), 3 deletions(-)

diff --git a/drivers/gpu/drm/drm_vblank.c b/drivers/gpu/drm/drm_vblank.c
index 258b78a29c..cd6501c646 100644
--- a/drivers/gpu/drm/drm_vblank.c
+++ b/drivers/gpu/drm/drm_vblank.c
@@ -1591,7 +1591,7 @@ static void drm_vblank_restore(struct drm_device *dev, unsigned int pipe)
 	ktime_t t_vblank;
 	struct drm_vblank_crtc *vblank;
 	int framedur_ns;
-	u64 diff_ns;
+	s64 diff_ns;
 	u32 cur_vblank, diff = 1;
 	u32 max_vblank_count = drm_max_vblank_count(dev, pipe);
 
@@ -1611,8 +1611,23 @@ static void drm_vblank_restore(struct drm_device *dev, unsigned int pipe)
 					 &t_vblank, false);
 
 	diff_ns = ktime_to_ns(ktime_sub(t_vblank, vblank->time));
-	if (framedur_ns)
-		diff = DIV_ROUND_CLOSEST_ULL(diff_ns, framedur_ns);
+	if (framedur_ns) {
+		s64 frames = DIV_S64_ROUND_CLOSEST(diff_ns, framedur_ns);
+
+		/*
+		 * The timestamp computed from the scanline position can be up
+		 * to about a frame too early, e.g. when PSR has stopped the
+		 * timing generator and the scanline counter has jumped
+		 * backwards. A diff of -1 thus means no vblanks were missed.
+		 * Anything more negative is unexpected.
+		 */
+		if (frames == -1)
+			frames = 0;
+		else if (drm_WARN_ON_ONCE(dev, frames < 0))
+			frames = 0;
+
+		diff = frames;
+	}
 
 
 	drm_dbg_vbl(dev,

---
base-commit: 45ae4867a164093be3c14b5840f01bb833481f83
change-id: 20261211-vblank-restore-signed-f8e169b508d9

Best regards,
--  
Quinn Valencia Cecil <qnncecil@gmail.com>


