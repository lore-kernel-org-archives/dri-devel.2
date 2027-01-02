Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF381606A683
	for <dri-devel@archiver.kernel.org>; Sat,  2 Jan 2027 09:52:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SmL0GMiC
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 16C3E10E251;
	Sat,  2 Jan 2027 09:52:49 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6C65310E251
 for <dri-devel@lists.freedesktop.org>; Sat,  2 Jan 2027 09:52:43 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 685A8600E5;
 Sat,  2 Jan 2027 09:52:42 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1798883562;
 b=OIXjiuuBwSN+occ7QN1+/FjItL0UfgDJKCHZs7rfSGbDFHaDHeeYZG5teNfLaQy9ssRQ
 4f+BiHKqaxNruwbiFNbHRDXPgoX24cg+uMOdnh0BkphGgY4fY9NZRs2SATGT7elNNlRh2
 tsOsFTA3/OXcXsFP66bqYveskcyiZ3kurbhSAz7HeS/IeaL/3VdmVa+T//dZG2q9Fi/Cm
 3Nslyg/Et8WiaXyWSvJqEguhx/YuDsho1iIaLA0yY7aZzCcIdGFb3g7LJv7v47n8ZIZ6o
 iajLaaRKAh6Vp6PQp0yeCskLw7HbiF+Y3RhJpEJKvsof3a0MBEt+CqDavpBk3Kj5gKA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1798883562;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To:Content-Transfer-Encoding;
 bh=rJEgrtRqytsh9S9qXiww/aA8qHwY4X5tlvBx21Upu0E=;
 b=T84J4172k/g3A6s4syiatv5F6CQyGRpM30OdA93pUoBjnWRTBtVuysgAk9BoQ4DjqIWV
 Pi7LVXLzK9MAzz2pKOAtE4+my/+XXqkhQuuNAGH6BqijNNcj+wNRMQmwqwypyiYW1n3cI
 4+xeh3n8RAaNH5niVH8PbFDPLZ5F3BNVLQdPxCd8NBloH4Hx3crI25m9eXEMV+sPVFGzS
 VYNse5Z4XFz74EwXF047JhIAI2CPWj1swVE2/uHECYmpQ1Q4VEY15KRPL8latMEhEtu+R
 4Lldfe3+SXhIEYIwJiaw5Art0L+82u5XRcBStmDxHRWjeYOtucPEXPk/h+6Dfn1jrhA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 897311F000C4;
 Sat,  2 Jan 2027 09:52:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798883562;
 bh=rJEgrtRqytsh9S9qXiww/aA8qHwY4X5tlvBx21Upu0E=;
 h=From:Date:Subject:To:Cc:Reply-To;
 b=SmL0GMiC6SHiODyntEtUAs+KipOTLHvbRbunKykm/afmkWRxIwuPiidF74ltJz6FB
 xVDLmOgiC+I4p7hwWoqCCy+vQeq9CATw3XD+xqmkwy8GzwoKKMguH52R3BMFeQqIPd
 Vxo7lWgJuK4KOw9plQyatO72SLWaSZvdwLUbo02WS6l5EhHzLVl2DmRZDFHF5uiW2k
 9VQIzDHFzW9KaeKoROQqQnCfLKuTxJbbzcl8OiKaIHT/T9ePcumTOvb7xgTD60s2Xs
 OSVwuU2lPETwmMHNKg9VnuMu5vBHA06s0sgj3UuxnlhnKjRXfx0FDtdm3632Df48BR
 NYzLUggCa/YSA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 1C4BC59515;
 Sat,  2 Jan 2027 09:52:41 +0000 (UTC)
From: Tyler Ross via B4 Relay
 <devnull+ardentsynapse.vinculumcloud.com@kernel.org>
Date: Sat, 02 Jan 2027 03:52:30 -0600
Subject: [PATCH v2] vt: don't draw the cursor of a hidden console
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20270102-hidden-console-cursor-v2-1-3f93c3eb456d@vinculumcloud.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/4WNQQ6CMBBFr0K6tmZaTAiuvIdhQaeDjIHWtLTRk
 N5dwAO4fMn7768iUmCK4lqtIlDmyN5toE+VwLF3D5JsNxYadAMKlBzZWnISvYt+IokpRB9kX19
 6QoBaq0Zs21eggd9H9979OCbzJFz22G6MHBcfPsdxVrv37yMrCdLWgK0xg2mgvWV2mKY04+STP
 aOfRVdK+QKZ6Q9E1AAAAA==
X-Change-ID: 20270101-hidden-console-cursor-a34aec003217
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>, Helge Deller <deller@gmx.de>, 
 Andrew Morton <akpm@linux-foundation.org>, 
 Antonino Daplas <adaplas@pol.net>
Cc: Thomas Zimmermann <tzimmermann@suse.de>, linux-serial@vger.kernel.org, 
 linux-fbdev@vger.kernel.org, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, stable@vger.kernel.org, 
 Tyler Ross <ardentsynapse@vinculumcloud.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798883560; l=3467;
 i=ardentsynapse@vinculumcloud.com; s=20270101; h=from:subject:message-id;
 bh=EN0vAJ6Sh8W1HhKxGRRG4DH42zb+1vejQ/G3BKhX5is=;
 b=63T+uAkyMIfWo7ke9z5ZuZ0lApNw/hVNB5uy8uMa3wIoDcCvEqWxuxK3SNAybIcHMPipUnm//
 fyhjgGqboOVB78vCXOd+HAr+mIZQGXfFL4LmEvCGbhqYHkLVhydSd6v
X-Developer-Key: i=ardentsynapse@vinculumcloud.com; a=ed25519;
 pk=T75MVYUwOiAsrzkIcb+Jj/hBrR1Prw3wsypChVg+tjE=
X-Endpoint-Received: by B4 Relay for
 ardentsynapse@vinculumcloud.com/20270101 with auth_id=2088
X-Original-From: Tyler Ross <ardentsynapse@vinculumcloud.com>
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
Reply-To: ardentsynapse@vinculumcloud.com
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-20.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Tyler Ross <ardentsynapse@vinculumcloud.com>

Setting a font on a background console with KDFONTOP, or writing its
cursor position through /dev/vcsaN, puts a stray character on the
visible console. To reproduce: place the cursor of tty3 on a letter,
switch to tty1 and set a font on tty3. The letter shows up on tty1, at
the cursor position of tty3, and stays until that cell is redrawn.

Both paths call hide_cursor() for a console that may not be visible. To
hide the cursor, fbcon draws the character below it, without checking
whether the console is on the screen. The soft cursor has a similar
problem: its saved character is shared by all consoles, so it can end up
in the text of the wrong one.

Touch the cursor in hide_cursor() only if the console is visible. Still
clear the selection in any case, as before.

redraw_screen() relied on hiding the cursor of a console that is no
longer visible: it changed vc_display_fg first and then called
hide_cursor() for the old console. With the new check, the soft cursor
would stay in the text of the old console. Hide the cursor before the
switch instead.

Found by LLM-written console tests in QEMU, which compare the screen
with a full redraw.

Fixes: 3c0ebc4c07ff ("vt: hide cursor prior to font changes to avoid out-of-bound reads")
Fixes: 9477e260b7ca ("[PATCH] fbcon: Fix screen artifacts when moving cursor")
Cc: stable@vger.kernel.org
Suggested-by: Helge Deller <deller@gmx.de>
Assisted-by: LLM
Signed-off-by: Tyler Ross <ardentsynapse@vinculumcloud.com>
---
Tested in QEMU only (bochs-drm, fbcon), with KASAN and lockdep: font
changes and /dev/vcsa* on hidden consoles, normal and VT_PROCESS
switches with the soft cursor, and random console operations. Not tested
on real hardware or vgacon.

An LLM wrote the tests and helped with the analysis, the code and the 
messages. I tried a different fix first, and reviewed this one before 
sending it.
---
Changes in v2:
- Check in hide_cursor() instead of in a new function (Helge Deller).
- Hide the old cursor in redraw_screen() before the switch, so that the
  soft cursor is still removed from the old console.
- Now a single patch: the check also covers putconsxy(), which was
  patch 2 in v1.
- Link to v1: https://patch.msgid.link/20270101-hidden-console-cursor-v1-0-d30c9bbfb709@vinculumcloud.com
---
 drivers/tty/vt/vt.c | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/drivers/tty/vt/vt.c b/drivers/tty/vt/vt.c
index e949c8474137..1bc100cf34f5 100644
--- a/drivers/tty/vt/vt.c
+++ b/drivers/tty/vt/vt.c
@@ -997,8 +997,10 @@ static void hide_cursor(struct vc_data *vc)
 	if (vc_is_sel(vc))
 		clear_selection();
 
-	vc->vc_sw->con_cursor(vc, false);
-	hide_softcursor(vc);
+	if (con_is_visible(vc)) {
+		vc->vc_sw->con_cursor(vc, false);
+		hide_softcursor(vc);
+	}
 }
 
 static void set_cursor(struct vc_data *vc)
@@ -1089,9 +1091,10 @@ void redraw_screen(struct vc_data *vc, int is_switch)
 			return;
 		if (!con_is_visible(vc))
 			redraw = 1;
+		/* hide_cursor() skips a console that is no longer visible. */
+		hide_cursor(old_vc);
 		*vc->vc_display_fg = vc;
 		fg_console = vc->vc_num;
-		hide_cursor(old_vc);
 		if (!con_is_visible(old_vc)) {
 			save_screen(old_vc);
 			set_origin(old_vc);

---
base-commit: 4282ca8931bb8199f569bb2bb46752b22b6b31f4
change-id: 20270101-hidden-console-cursor-a34aec003217

Best regards,
--  
Tyler Ross <ardentsynapse@vinculumcloud.com>


