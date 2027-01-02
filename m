Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 091D9606A31F
	for <dri-devel@archiver.kernel.org>; Sat,  2 Jan 2027 04:42:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gyCR86vO
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 46EF010E1C9;
	Sat,  2 Jan 2027 04:42:30 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D146410E1C9
 for <dri-devel@lists.freedesktop.org>; Sat,  2 Jan 2027 04:42:23 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 9EAB8409FB;
 Sat,  2 Jan 2027 04:42:23 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1798864943;
 b=00Eminp9lfzTUV0SIdNEr+ah/fMnUNZINmvxA0/qA9JTmdMnYytciUi+WFblTpS2tp6x
 0EpoN4lLbxgJ5RCF6QTfYOVQoazJHNpEQthBALYeoq6BuJFKak24Tz/ENWwcQyYInMzPh
 AEuwqgFvoIav57989EEQxYQXoWVkOOlqig5gnQ24ze0djSXkZ2DAcr2iuzDaP5skzYkr1
 qR+OfPXI7wagcdwhBMdL8pGAhDTXwVb99ivv5eqHPcG9cujPglph3PMx+xjE1HUzQFulZ
 WsDRXIi5KWD0Fx0tvXwT+a4ToWVy+wqlhixfUVUsTxr74cDtqwPbtoGoaR5D0n0WVFg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1798864943;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To:Content-Transfer-Encoding;
 bh=zIKatfTP8YpKyiyrRz8QBpJjCTwgBpU3Ff7NONo/jZ8=;
 b=kbsJp2k660+kIYCiUG+1Z87daOEK6PC5/zgTuLhulkYtFXrsymm6prGIrsQylZM6SwUL
 DalDT83ERBk+hNlvtPWEmoPKB8jYNhivnNJFPPnZfNMexhKdjdfHPaZRrvQ+lBJ2dDXvf
 kWxkrUG9tZywUFbzkykVSVbebqe+dt2MtyCR/Jxb+vK6bN+7a2hv4h6dlTMuiOhV0oV9r
 QBe4qkydn50zJwE7oAumxdXl81TkIgUmjYpyFOpyzs16M1L41QORzbWbJhl0orCQgh5th
 kc2FMq+MlIIGUYAQvRhJS1KVr5G4f+dDl2IaciUb3hp8+QBmbo94l3V7b7abcZT6FnQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 1033A1F000D3;
 Sat,  2 Jan 2027 04:42:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798864943;
 bh=zIKatfTP8YpKyiyrRz8QBpJjCTwgBpU3Ff7NONo/jZ8=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=gyCR86vOxXFpXpOfc0kn6yV75F+3LY2cF2WUjv8YFyJ1J9ym7kqNEp19PDOT+SKrG
 193XpkBsvL1mcT7jdLsbaD3BWj1fs1Fm+cAdR7ztn+UqIQ5uQOm4UZyFBzybrcJ8+g
 /96jZxxHkXFR8ztyFQt2RS97gKgsevQAufaXRE/1pQ8d8EPHU8kFHrA72BvwMIjgvn
 kg8UV47AVBc40V0dtEV25jsNGfzzf4chT770wRqdbDGm82Vef4Mv3nsf0FOE5jwIU7
 CZGoyh8MuGiterAtB7BLAjKeLzyyd/W0U20NyT6NY3/ZJoOebcwD1ieeeyODxMPAHW
 ogd1cdaVVHQiQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 8DE4259472;
 Sat,  2 Jan 2027 04:42:22 +0000 (UTC)
From: Tyler Ross via B4 Relay
 <devnull+ardentsynapse.vinculumcloud.com@kernel.org>
Date: Fri, 01 Jan 2027 22:41:23 -0600
Subject: [PATCH 2/2] vt: don't draw the cursor on a hidden console in
 putconsxy()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20270101-hidden-console-cursor-v1-2-d30c9bbfb709@vinculumcloud.com>
References: <20270101-hidden-console-cursor-v1-0-d30c9bbfb709@vinculumcloud.com>
In-Reply-To: <20270101-hidden-console-cursor-v1-0-d30c9bbfb709@vinculumcloud.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>, Helge Deller <deller@gmx.de>, 
 Andrew Morton <akpm@linux-foundation.org>, 
 Antonino Daplas <adaplas@pol.net>
Cc: Thomas Zimmermann <tzimmermann@suse.de>, linux-serial@vger.kernel.org, 
 linux-fbdev@vger.kernel.org, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, Tyler Ross <ardentsynapse@vinculumcloud.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798864941; l=1464;
 i=ardentsynapse@vinculumcloud.com; s=20270101; h=from:subject:message-id;
 bh=0mJrd1XX/sRUvk5pFFGCmzoTxCFJu3Sk50k9i3DCwbA=;
 b=WJM2X74qn6OV6S7AWazIp+IpWHcmhMBJGCKti3NnTmh7RS1KEtdTvlZZHyFYsmmI1cURo87sO
 rLLV5ZKQpmDBVbVWAUfvu90NDSFJltD9Le5xe2b8YX0K+jXQs9HNG0u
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

Writing the cursor position of a console in the background through
/dev/vcsaN can put a stray character on the visible console. It will
draw the character below the old cursor position from the hidden
console.

A call to putconsxy() on any console will call hide_cursor(). To hide
the cursor, fbcon writes the character below it and doesn't check
whether the console is visible. set_cursor(), which putconsxy() calls
afterwards, will do the appropriate check.

Hide the cursor only if the console is visible.

This issue was found and confirmed during LLM-designed console tests in
QEMU, by reading the other callers of hide_cursor() after discovering
the same issue while testing font changes.

Fixes: 9477e260b7ca ("[PATCH] fbcon: Fix screen artifacts when moving cursor")
Assisted-by: LLM
Signed-off-by: Tyler Ross <ardentsynapse@vinculumcloud.com>
---
 drivers/tty/vt/vt.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/tty/vt/vt.c b/drivers/tty/vt/vt.c
index a6add0514a5e..1a2af323cf79 100644
--- a/drivers/tty/vt/vt.c
+++ b/drivers/tty/vt/vt.c
@@ -5334,7 +5334,9 @@ void getconsxy(const struct vc_data *vc, unsigned char xy[static 2])
 
 void putconsxy(struct vc_data *vc, unsigned char xy[static const 2])
 {
-	hide_cursor(vc);
+	/* Only hide a cursor on a visible console. */
+	if (con_is_visible(vc))
+		hide_cursor(vc);
 	gotoxy(vc, xy[0], xy[1]);
 	set_cursor(vc);
 }

-- 
2.98.0


