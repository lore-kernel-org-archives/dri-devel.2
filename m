Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CA76606A31F
	for <dri-devel@archiver.kernel.org>; Sat,  2 Jan 2027 04:42:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JZGmASX2
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4B45E10E2B7;
	Sat,  2 Jan 2027 04:42:30 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3899F10E2BE
 for <dri-devel@lists.freedesktop.org>; Sat,  2 Jan 2027 04:42:24 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 3E8DC60209;
 Sat,  2 Jan 2027 04:42:23 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1798864942;
 b=Jp6YsVfWyu0/uZRzhAgef/CPLivUQh2lvizNwgOBZKQ3juiINUxXiIlVXexxVWJPnvNc
 pis+u3Ys4DQQ4tpktqOxN0YNDrAhf1YC40EyUBMJvYJ1XUIAk9XVxClWsVXsKa3TMSE9o
 R8rkgbTRxfhPMCeo6erldO7nPLU5oOM97xbTeKWODdPspT8X3glmkJBnIowY0hWpHOwHF
 GgFZyvTzbh48UWQymvfgQvhwGwH/3uQs9pOCEkpMHEszsFaeyyQGwkT63Hh3VvGSYaPRa
 Ym3Ssh78gyiIsnH6KmG3R3jULu+8SCbQFW4RLvvBa25s8fAE7IfA9dDK3h3ckllHC2g==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1798864942;
 h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To;
 bh=dF59YDEx9rrQRXhpXGLCKNF3DosiSv2NOz+E/AA4rgs=;
 b=wsn15V9zWOKxvT3krqJ47aaCmjr0OlD74azArYO++5sipZ+iLmwwg0MAi94a6HX0cNFl
 WiBltiwJnzcBujdvlau4i+PEon8prjtP58NFZCE32Z3xD+lQOyPPC3kaLxq8S9bYieLpL
 xfYAZueigOMzHgU1NPHr+abdGju9FVjmiZzn2fh2Xkf3ATgmXLcfLf7PZmIdlSGOlcyku
 rdzgmi5kE0GfK/YtvixBAwYquPQxPXD9rePrE1eyj8Hg8Y7sM70v2DFoK9fM6L5HhL+I9
 4a1aHzLY8dIunLMky9l/yJKxMYt9HQCIgaZCy/0PXhcyl+vazLlZw1djdKYEzzlEQsw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 7DA771F000CA;
 Sat,  2 Jan 2027 04:42:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798864942;
 bh=dF59YDEx9rrQRXhpXGLCKNF3DosiSv2NOz+E/AA4rgs=;
 h=From:Subject:Date:To:Cc:Reply-To;
 b=JZGmASX2rb92UAMvI2ldk6j2v8MKXRAeZO6GR/Vt1cBHXS+4LOsF2PZPXQys2sy14
 jTz/aRn2dMnP568diEkAL49P3NZk2vzWdgJyhz8uh+K5A7/XkgAmUGCQ6OPh3P+W68
 lIqAqW288hpYyQpLJ28Gqv05VKLvHa6xMCFKx3ybNMRlNZ94x/0sMfIdsfF+JJI5R9
 pT4g6z6pd3HFQtI/RsMMh6fLK1fGlkyUTSzp6HB6JtwTXs0OWMubQ005ZmqdwLc9Wi
 S6Gv4B2WI3m5apeqbR/3iRXScCx/i7tQ1sR1AtttvlUJMfF/dLTbyHqTSfUMdqNU2W
 SO9godvUazhDw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 0B3E95946B;
 Sat,  2 Jan 2027 04:42:22 +0000 (UTC)
From: Tyler Ross via B4 Relay
 <devnull+ardentsynapse.vinculumcloud.com@kernel.org>
Subject: [PATCH 0/2] vt: don't draw cursor on a hidden console
Date: Fri, 01 Jan 2027 22:41:21 -0600
Message-Id: <20270101-hidden-console-cursor-v1-0-d30c9bbfb709@vinculumcloud.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMwQrCMAyA4VcZORtIW2Hgq4iHmkYXkVYSNwZj7
 27V43f4/w1cTMXhNGxgsqhrqx3hMABPud4FtXRDpDhSoICTliIVuVVvT0GezZthTscsTJRiGKG
 3L5Obrr/v+fK3z9eH8Ps7g33/AAlQDON5AAAA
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798864941; l=1609;
 i=ardentsynapse@vinculumcloud.com; s=20270101; h=from:subject:message-id;
 bh=O7FydQADo9rFPD/6k4ejXWbZW4ZUR1EkEZ4F3ETVoak=;
 b=hv89XVszK06dtmylYKwprZERO7Wv0g0YPgkmiWA/0h2fendtpP/I/wvmAOMiyTYHmALKTxirt
 1kfsrddUIEpDTqi07Km2Z+wEIyhGPlT1G9Rji4IMDjZcKVaIfmZEced
X-Developer-Key: i=ardentsynapse@vinculumcloud.com; a=ed25519;
 pk=T75MVYUwOiAsrzkIcb+Jj/hBrR1Prw3wsypChVg+tjE=
X-Endpoint-Received: by B4 Relay for
 ardentsynapse@vinculumcloud.com/20270101 with auth_id=2088
X-Original-From: Tyler Ross <ardentsynapse@vinculumcloud.com>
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
X-Spam-Status: No, score=-15.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Changing the font of a background console, or its cursor position
through /dev/vcsa*, puts a stray character onto the currently visible
console. This happens because both call hide_cursor(), even for a
console that isn't currently on-screen.

The first patch fixes a regression from August 2026 which first appeared
in linux kernel v7.3. The second patch fixes a similar issue in
putconsxy() from 2006.

Steps-to-reproduce with tty1 on screen, and tty3 in the background:
    - Writing "\033[H123456789\033[1;3H" on /dev/tty3; puts the cursor
      onto number 3.
    - Change to any font on tty3 with KDFONTOP (KD_FONT_OP_SET)
    - The number 3 gets written to tty1, the third column of the first
      line.

Issue was found while testing in QEMU with bochs-drm and fbcon while
using KASAN and lockdep by comparing the screen with a full redraw. This
is also how the patches were tested. This wasn't tested on real hardware
or vgacon.

An LLM found this issue with console tests it wrote, and drafted a first
version of the fix and the messages. I rewrote the patches and messages
by hand, and the LLM then reviewed and tested the result.

---
Tyler Ross (2):
      vt: don't draw cursor on a hidden console on font changes
      vt: don't draw the cursor on a hidden console in putconsxy()

 drivers/tty/vt/vt.c | 20 +++++++++++++++++---
 1 file changed, 17 insertions(+), 3 deletions(-)
---
base-commit: 4282ca8931bb8199f569bb2bb46752b22b6b31f4
change-id: 20270101-hidden-console-cursor-a34aec003217

Best regards,
--  
Tyler Ross <ardentsynapse@vinculumcloud.com>


