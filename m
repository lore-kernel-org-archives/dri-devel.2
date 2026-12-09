Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5519C606A31D
	for <dri-devel@archiver.kernel.org>; Wed,  9 Dec 2026 09:15:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ia8K7PHk
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id BD07710E55C;
	Wed,  9 Dec 2026 09:15:50 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id CA8BA1120C7
 for <dri-devel@lists.freedesktop.org>; Wed,  9 Dec 2026 09:15:44 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 7449760E19;
 Wed,  9 Dec 2026 09:15:43 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1796807743;
 b=WneD6VFdJVD6B+qAu9KhaDv3ruiRdodl2xittk8spy7ShDU8Yc3S9PO8a1BrFAmmZN8n
 fjcNijTGQumhePK8o2xvMbv8wQTkbh/L3r2E1oFS7V7cV58I7uxHpKT8mD+vcJ3qPyOY4
 uw8H1q0ttRsBg5x+6DXjgvF2Z1v/SAeL4zNs2cveKEz39k1viRnknklURIF04WFA+uCsk
 cRVRoWhXwWD0LWgmycvXMcaPFff32zi9iUVCaYutHr0k40pfwcALSbwTBHff3ebT1mjtZ
 e3hg7XDQLjfSQm7jumsIOun76jUos+nXfzQhrlgAah8yyBmEtL1c5yemaPamts4wgZw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1796807743;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Content-Transfer-Encoding:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:
 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To;
 bh=WNNiDSnfZn9qBA/3tFEKLt7nP4NpTYmTiM1WHLXXulo=;
 b=UIwWzN/mZ+eDd6GSJh4A6CIYHKIpqlB8KCw3yNWTXxdF4SnUN72+mJZakEQ+Xm7KgclE
 JoNz+q3bYazAdE2PB5oQyNyya9I0bH+iGrocSiBhbXSm+5o0CVyZ4496bdhfYCFcpqrel
 7D1UM0/Zg0WpiAP+UoDqos20GDgXQcPmJt/JHgGKygSyWady0O7epYpItiknAomU7WrZt
 6SKi85y2o5kiYBcMTTg/uv3xbg5kV4+KDo22ix756scN/HVQgywD3rYQFNP3CmtK3WgyX
 1I8TVHEo1f4UuwvfvR8Tn7Pa+fUpSEkaPS0ktAkF76gxqOTgSVit4lBLSBcCGeOpNvw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id AAD3E1F0092B;
 Wed,  9 Dec 2026 09:15:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796807743;
 bh=WNNiDSnfZn9qBA/3tFEKLt7nP4NpTYmTiM1WHLXXulo=;
 h=From:Date:Subject:To:Cc:Reply-To;
 b=ia8K7PHkROnnARm9aNf9KoKTUqIMfXx5mfC2uVVVsAfbrFZ5EDINme4y/UDTIJ711
 8ho48Mj9cgG8E3ay0owN/ux11mqIOeoZX4Ydq8ESLCON4zLxEb8Bsj8OqREXNM0UE5
 o1dgE16IxObGTjzotl1s5knAZ4t9z+qWJVu4+ju1jAPOa2sNOMevIt0vDB/DzwM2VG
 3j9QE05msnru9aT8Jn593yTb+veByu5WW5WB7WEsVYlZyug7cstIO0IypHwLSzVGYB
 yLBF1rFJZXHW8d57w+q5N0NGJ2QlWA/mL7apropujAakCDGLGWJ0iQsh+FB2RvKSOc
 oI52NfAKWn8sQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 2DCCE517EA;
 Wed,  9 Dec 2026 09:15:42 +0000 (UTC)
From: Ian Dempsey via B4 Relay <devnull+i.ijd.io@kernel.org>
Date: Wed, 09 Dec 2026 01:15:42 -0800
Subject: [PATCH v2] drm: panel-orientation-quirks: Add Chuwi MiniBook X
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261209-minibook-x-v2-v2-1-6b7a1a93b69c@ijd.io>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyjHQUlJIzE
 vPSU3UzU4B8JSMDIzNDIwNL3dzMvMyk/Pxs3QrdMiNdY8tEI0OLJENjc0MLJaCegqLUtMwKsHn
 RsRB+cWlSVmpyCcgQpdpaAJtMHRBxAAAA
X-Change-ID: 20261209-minibook-x-v2-39a218b13718
To: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>
Cc: David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Hans de Goede <hansg@kernel.org>, 
 Ibrahim Burak Yorulmaz <iburaky.dev@gmail.com>, 
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org, Ian Dempsey <i@ijd.io>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796807741; l=2053;
 i=i@ijd.io; s=20261209; h=from:subject:message-id;
 bh=liYCIVT3J3j662+aLOmdBviBlTzBaMGA46jmIHPizf0=;
 b=K2CYF/bRVHlTZNLst3TNWLOAfuUUjX261YtFDkblt/JlYHt3YA2NJfWeqLCCGrKfA6+ljikVN
 9O8Gc9j7+8YCcBQILpt1rsGGBelIj7toeLmrdMNFltqVqhA9UYuOwt2
X-Developer-Key: i=i@ijd.io; a=ed25519;
 pk=59PwwNIHL2gReUEzF0nszVmEC9EPlp+2S5qVnhY+RgE=
X-Endpoint-Received: by B4 Relay for i@ijd.io/20261209 with auth_id=1810
X-Original-From: Ian Dempsey <i@ijd.io>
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
Reply-To: i@ijd.io
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Ibrahim Burak Yorulmaz <iburaky.dev@gmail.com>

The Chuwi MiniBook X (CWI558) uses a tablet screen which is oriented
incorrectly by default. This adds a DMI quirk to rotate the panel into
the correct orientation.

The match also covers the MiniBook X U300 (2026), which reports the
same DMI product name and uses the same 1200x1920 portrait panel,
mounted the same way.

Signed-off-by: Ibrahim Burak Yorulmaz <iburaky.dev@gmail.com>
Cc: stable@vger.kernel.org
Tested-by: Ian Dempsey <i@ijd.io> # MiniBook X U300
Signed-off-by: Ian Dempsey <i@ijd.io>
---
v2:
- Use the drm: panel-orientation-quirks: subject prefix (v1 used
  platform/x86:).
- Mention that the match also covers the MiniBook X U300, and add a
  Tested-by from that model: on 7.3.7 with this patch and no video= or
  fbcon= parameters, DSI-1 reports "panel orientation: Right Side Up"
  and the console and desktop come up upright.
- Add Cc: stable.
- Resent on Ibrahim's behalf, with his authorship kept.

v1: https://lore.kernel.org/all/20250708004739.9792-1-iburaky.dev@gmail.com/
---
 drivers/gpu/drm/drm_panel_orientation_quirks.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/gpu/drm/drm_panel_orientation_quirks.c b/drivers/gpu/drm/drm_panel_orientation_quirks.c
index 813a204cd..1b30f6669 100644
--- a/drivers/gpu/drm/drm_panel_orientation_quirks.c
+++ b/drivers/gpu/drm/drm_panel_orientation_quirks.c
@@ -283,6 +283,12 @@ static const struct dmi_system_id orientation_data[] = {
 		  DMI_EXACT_MATCH(DMI_PRODUCT_NAME, "Hi10 pro tablet"),
 		},
 		.driver_data = (void *)&lcd1200x1920_rightside_up,
+	}, {	/* Chuwi MiniBook X (CWI558) */
+		.matches = {
+		  DMI_MATCH(DMI_SYS_VENDOR, "CHUWI"),
+		  DMI_EXACT_MATCH(DMI_PRODUCT_NAME, "MiniBook X"),
+		},
+		.driver_data = (void *)&lcd1200x1920_rightside_up,
 	}, {	/* Dynabook K50 */
 		.matches = {
 		  DMI_EXACT_MATCH(DMI_SYS_VENDOR, "Dynabook Inc."),

---
base-commit: 19cc08c1a6a650f8e54c0461ff198be6448f425d
change-id: 20261209-minibook-x-v2-39a218b13718

Best regards,
--  
Ian Dempsey <i@ijd.io>


