Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5429606A31F
	for <dri-devel@archiver.kernel.org>; Sat,  2 Jan 2027 04:42:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A/Fj/5kz
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 489D910E2BE;
	Sat,  2 Jan 2027 04:42:32 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 386EC10E2B7
 for <dri-devel@lists.freedesktop.org>; Sat,  2 Jan 2027 04:42:24 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id A7E2C60D61;
 Sat,  2 Jan 2027 04:42:23 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1798864943;
 b=RkAVjKew/nHdA5GgGKB5GQlZHx9J7reakCfVFmR1v0kTMPv8Gzuv2qLNSZQU3xCatZUh
 2ynwS7EMbyuusdmx+PKLy9c+619tV0WzMH+eHia+6XrKmFz5dTeUSSzIhGtx7wNgt1ftK
 b6WZO56MOoZaSQGP9xgsM2f6F9BHh41Qj7d0pFrct8crp1rVKSKpwmE9WNwD4Xrd4semK
 EXa00u419iCzit/xd2YrnfW/50TVfjVWgU+IK5I2cwnaykAwfaAyXgxatM2GRUdsKUYpy
 UTEyrPqf5CVpKTSxWFLN0mGoYTwuCjNFfr0j0YhB87T7uDMzt60p5+PD9FhEX3bLQ+g==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1798864943;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To:Content-Transfer-Encoding;
 bh=xkyIsQeCu+VYBiT0yhg9uQOMkdcR3QQ1XQYMO4/Q7E0=;
 b=tpUuGU4DlwNn5yRtfByQ5LPIkzxp4Ij5RsdWkOP5ni0absupZzozwCfpqqWyZH0yWskG
 GyakoFBuvSpFxfCuyJZGiF3C2ScqnT5DlN3CYnLvVTSRBQ39yZhea6LEaAtjTYp98Ow0t
 mbQqOtqvmIt2aTswptA2ka2hqp1vzIaK3yBizYLLzz89la3dVA9WZqV7T6w941XNSThv4
 BTKvrxayPr+cWGFMltR8UaAPOmP8F9Rh7Rn58UGDwKCOe1livRnadF7K2eUYS8t/GT8os
 hy2p1lBK8AWBJ7GO+PW49RuIfEvZlHnazIrAOW6gkd3lFabV7bWadSZqPCQZUVp2d6Q==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id C4C5F1F000D0;
 Sat,  2 Jan 2027 04:42:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798864943;
 bh=xkyIsQeCu+VYBiT0yhg9uQOMkdcR3QQ1XQYMO4/Q7E0=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=A/Fj/5kzJFxKzo+GpwzjbZ6f1axOieG4h5aHf5RZASbbbzpMpqEbHrP63gxQ6WRBz
 7SvpJNiAYCktwjq3HAnn+NNh5hf5sGnJij20nxxkjkQJ3m6518XbctSd1TgSvCVKxy
 pHm6dwZUvkZ+SKIKSTNGgnI9o1Dy6zQ3MckcEx0tN/K/fFaJNzoAqpOmM1HilgVOe2
 FynaYFP8eVeAWQL/QGptyySS5gVlFFHmwPM7MIDujULq4QWoFG7N+xrZuj4myuwcyd
 gC5fK1iHV+kjtU2jW+Gh6PI56qV7y+XchF7ZGjuaJtavwqqwHeRdohaoCqbYGdDxi6
 PdlgtZH2Q6RoA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 4DCA75946E;
 Sat,  2 Jan 2027 04:42:22 +0000 (UTC)
From: Tyler Ross via B4 Relay
 <devnull+ardentsynapse.vinculumcloud.com@kernel.org>
Date: Fri, 01 Jan 2027 22:41:22 -0600
Subject: [PATCH 1/2] vt: don't draw cursor on a hidden console on font changes
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20270101-hidden-console-cursor-v1-1-d30c9bbfb709@vinculumcloud.com>
References: <20270101-hidden-console-cursor-v1-0-d30c9bbfb709@vinculumcloud.com>
In-Reply-To: <20270101-hidden-console-cursor-v1-0-d30c9bbfb709@vinculumcloud.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>, Helge Deller <deller@gmx.de>, 
 Andrew Morton <akpm@linux-foundation.org>, 
 Antonino Daplas <adaplas@pol.net>
Cc: Thomas Zimmermann <tzimmermann@suse.de>, linux-serial@vger.kernel.org, 
 linux-fbdev@vger.kernel.org, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, stable@vger.kernel.org, 
 Tyler Ross <ardentsynapse@vinculumcloud.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798864941; l=2719;
 i=ardentsynapse@vinculumcloud.com; s=20270101; h=from:subject:message-id;
 bh=BZ2O/E9M7gVYFhHibMVvviSgzuOtacRFp9kjiL3HNZ0=;
 b=Lb5w3KO14eZZQPQN6XjYoeD13PFiQuc9Pw9jefBd+1Rheh1I+g1zVOXuYCa5n1GEbJv4pK6lq
 QbUoB1QOd96Bk3vAlsZFjtT+w2G1sAViRdxPe6dkEtvmhrRwOqp7QN3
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

Setting a font on a background console with KDFONTOP (KD_FONT_OP_SET)
puts a stray character on the visible console. To reproduce: Place a
cursor on tty3 on a letter, switch to tty1, and use the KDFONTOP ioctl
on tty3. The alphanumeric symbol highlighted by the cursor will show
itself on the visible tty1, at the cursor position of tty3. The
character will be visible until redrawn.

This issue was introduced by commit 3c0ebc4c07ff ("vt: hide cursor prior
to font changes to avoid out-of-bound reads"); that commit caused
con_font_default() and con_font_set() to call hide_cursor() for any
console. To hide the cursor, fbcon then draws the character beneath it.
There's no check in fbcon_cursor() for whether the console is visible or
not, causing the character to end up on the screen of another console.

Hide the cursor only if the console is visible. A console in the
background has no cursor on the screen. Still clear its selection, as
before.

Found this issue while having an LLM write a series of tests for
console operations in QEMU, which compares the screen to a full redraw.

Fixes: 3c0ebc4c07ff ("vt: hide cursor prior to font changes to avoid out-of-bound reads")
Cc: stable@vger.kernel.org
Assisted-by: LLM
Signed-off-by: Tyler Ross <ardentsynapse@vinculumcloud.com>
---
 drivers/tty/vt/vt.c | 16 ++++++++++++++--
 1 file changed, 14 insertions(+), 2 deletions(-)

diff --git a/drivers/tty/vt/vt.c b/drivers/tty/vt/vt.c
index e949c8474137..a6add0514a5e 100644
--- a/drivers/tty/vt/vt.c
+++ b/drivers/tty/vt/vt.c
@@ -5188,6 +5188,18 @@ static int con_font_get(struct vc_data *vc, struct console_font_op *op)
 	return 0;
 }
 
+/*
+ * Only hide the cursor for a currently visible console, otherwise
+ * a hidden console may draw a character to the visible console.
+ */
+static void con_font_hide_cursor(struct vc_data *vc)
+{
+	if (con_is_visible(vc))
+		hide_cursor(vc);
+	else if (vc_is_sel(vc))
+		clear_selection();
+}
+
 static int con_font_set(struct vc_data *vc, const struct console_font_op *op)
 {
 	struct console_font font;
@@ -5223,7 +5235,7 @@ static int con_font_set(struct vc_data *vc, const struct console_font_op *op)
 		return -ENOSYS;
 
 	/* hide selection and cursor prior font changes */
-	hide_cursor(vc);
+	con_font_hide_cursor(vc);
 
 	return vc->vc_sw->con_font_set(vc, &font, vpitch, op->flags);
 }
@@ -5248,7 +5260,7 @@ static int con_font_default(struct vc_data *vc, struct console_font_op *op)
 			return -ENOSYS;
 
 		/* hide selection and cursor prior font changes */
-		hide_cursor(vc);
+		con_font_hide_cursor(vc);
 
 		int ret = vc->vc_sw->con_font_default(vc, &font, s);
 		if (ret)

-- 
2.98.0


