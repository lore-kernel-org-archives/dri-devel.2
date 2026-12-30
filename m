Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 333F8606A335
	for <dri-devel@archiver.kernel.org>; Wed, 30 Dec 2026 02:08:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lucidmail.xyz header.i=@lucidmail.xyz header.a=rsa-sha256 header.s=dkim header.b=ryYel6bS
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9B32410E044;
	Wed, 30 Dec 2026 02:08:26 +0000 (UTC)
Received: from mail.lucidmail.xyz (mail.lucidmail.xyz [78.46.175.68])
 by gabe.freedesktop.org (Postfix) with ESMTPS id BB05D10E044
 for <dri-devel@lists.freedesktop.org>; Wed, 30 Dec 2026 02:08:20 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id CC5971780A7; Wed, 30 Dec 2026 03:08:17 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=lucidmail.xyz;
 s=dkim; t=1798596498; h=from:subject:date:message-id:to:cc:mime-version:
 content-transfer-encoding:in-reply-to:references;
 bh=Aql6PXONPe9Em04To5tAy3dfhR7rqrlfuY++36EXJDQ=;
 b=ryYel6bSLfZjgHZ9XnhM+CognnzTEkvQS4V/lXcPAUeszOola5KlJ2J2eTBDV6zFFnHrWY
 S1r796cjkJgTLMn8L0XCmHWgksS/eGE7QHum95PShDx599n1sc778MERrVjL2kKtDxsKTm
 6lGUbvcqP/cqcoX0F8+ehnS0AJbHG6QNdictSXUPMGw86CDHLnYy3lZ8LiflqN6QnTDpXU
 E7e8INjazef9TyIHisqBLV3bIPKqG0ZFt4htplETyeY4WaV6+YVJuTqMsC6yvBIOnwz+H5
 Mrr2r7lE+zba+h38DOvZjLNFaz+tb4LV1ZLJTQy+fIn+qEUl6l2Y4NVrLVgujQ==
From: Leonard Widler <leow149@lucidmail.xyz>
To: Helge Deller <deller@gmx.de>,
	Thomas Zimmermann <tzimmermann@suse.de>
Cc: sashiko-bot@kernel.org, Yao Yiqi <yyaqia@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, linux-fbdev@vger.kernel.org,
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] fbcon: Keep the cursor blinking when the console lock is
 busy
Date: Wed, 30 Dec 2026 03:08:17 +0100
Message-ID: <20261230020817.2113068-1-leow149@lucidmail.xyz>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <sashiko-outbox-292247@kernel.org>
References: <20261230015453.2106011-1-leow149@lucidmail.xyz>
 <sashiko-outbox-292247@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Last-TLS-Session-Version: TLSv1.3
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
X-Spam-Status: No, score=-7.4 required=3.0 tests=BAYES_00,BULK_RE_SUSP_NTLD,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,FROM_SUSPICIOUS_NTLD,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,T_PDS_OTHER_BAD_TLD,USER_AGENT_GIT autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, 30 Dec 2026, sashiko-bot@kernel.org wrote:
> Can this unlocked queue_delayed_work() race with fbcon_del_cursor_work()
> and leave par->cursor_work pending after blinking is stopped?

The race is there, but it doesn't bring the blinking back.
fbcon_del_cursor_work() has already cleared cursor_blink_on, so the extra
run sees that and stops. Until then, cursor_blink still reads as 1 in
sysfs, normally for 200 ms.

> Is this plain read of par->cur_blink_jiffies a data race?

The unlocked read of cur_blink_jiffies can at worst use the old interval
for one blink.

I can send a v2 with READ_ONCE()/WRITE_ONCE() and a check of
cursor_blink_on before queueing, if you prefer that.

Leonard
