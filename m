Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2DD6606A31A
	for <dri-devel@archiver.kernel.org>; Tue,  1 Dec 2026 08:55:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TKEJU2Os
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3C6B910E95A;
	Tue,  1 Dec 2026 08:54:56 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C0C9C10E95A;
 Tue,  1 Dec 2026 08:54:50 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 9C92860E11;
 Tue,  1 Dec 2026 08:54:49 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 76A411F000C1;
 Tue,  1 Dec 2026 08:54:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796115289;
 bh=XTXUvYk8BDXMjBvnG07ir0f2RuS+/9nAEuAZQAqCBSw=;
 h=From:To:Cc:Subject:Date;
 b=TKEJU2Ose2Bo6TyDQZSft0SaQKh+PylA0jPIq+kbTJ2IkEYdwrbTF8/8RMLe4ef3i
 7o/MUsY68p8KLK6KVG5jJsK8/gyXhnjRmr0d+yF3LlPSdphRZCcy4ita90+3KGEC0Q
 LEUqQwlihnoJINkXbA5za83TNq2fGNKkKrv32K4fsOzFXeEdNh1z0cqr7ZckO+Wuof
 +tgJfiy4+2fhVva0133ELgXDP+VEJ3kwHGUOpncN0pCq0qBWMG3mBf4Z/Plz+bZr1Y
 dLAA4L6f0VIenMxP2mb2BVP5l+GSpORtbUYw1SKyxdSHn913pLRBMGSh2Zu1QwUjff
 s4i2qUoGOuYmA==
From: Tzung-Bi Shih <tzungbi@kernel.org>
To: Jani Nikula <jani.nikula@linux.intel.com>,
 Rodrigo Vivi <rodrigo.vivi@intel.com>,
 Joonas Lahtinen <joonas.lahtinen@linux.intel.com>,
 Tvrtko Ursulin <tursulin@ursulin.net>
Cc: David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 intel-gfx@lists.freedesktop.org, intel-xe@lists.freedesktop.org,
 dri-devel@lists.freedesktop.org, tzungbi@kernel.org,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: [PATCH] drm/i915/hdcp: Call drm_connector_list_iter_end() on early
 return
Date: Tue,  1 Dec 2026 08:53:40 +0000
Message-ID: <20261201085340.1471343-1-tzungbi@kernel.org>
X-Mailer: git-send-email 2.56.1.839.g22a8290db9-goog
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
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Commit 9284ab3b6e77 ("drm/i915/hdcp: check streams[] bounds before
overflow") moved the data->k bounds check in
intel_hdcp_required_content_stream() into the loop, returning -EINVAL
directly without calling drm_connector_list_iter_end() to release held
resources.

Call drm_connector_list_iter_end() before returning -EINVAL.

Fixes: 9284ab3b6e77 ("drm/i915/hdcp: check streams[] bounds before overflow")
Cc: stable@vger.kernel.org
Signed-off-by: Tzung-Bi Shih <tzungbi@kernel.org>
---
 drivers/gpu/drm/i915/display/intel_hdcp.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/i915/display/intel_hdcp.c b/drivers/gpu/drm/i915/display/intel_hdcp.c
index dad0c854e4fa..2c1ce65e7f9a 100644
--- a/drivers/gpu/drm/i915/display/intel_hdcp.c
+++ b/drivers/gpu/drm/i915/display/intel_hdcp.c
@@ -145,8 +145,10 @@ intel_hdcp_required_content_stream(struct intel_atomic_state *state,
 		if (!new_conn_state || !new_conn_state->crtc)
 			continue;
 
-		if (drm_WARN_ON(display->drm, data->k >= INTEL_NUM_PIPES(display)))
+		if (drm_WARN_ON(display->drm, data->k >= INTEL_NUM_PIPES(display))) {
+			drm_connector_list_iter_end(&conn_iter);
 			return -EINVAL;
+		}
 
 		data->streams[data->k].stream_id =
 			intel_conn_to_vcpi(state, connector);
-- 
2.56.1.839.g22a8290db9-goog

