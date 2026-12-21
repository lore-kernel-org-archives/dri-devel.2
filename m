Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7D04606CB69
	for <dri-devel@archiver.kernel.org>; Mon, 21 Dec 2026 18:31:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=ukr.net header.i=@ukr.net header.a=rsa-sha256 header.s=ffe header.b=ieCNETLO
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4C60210F978;
	Mon, 21 Dec 2026 18:31:20 +0000 (UTC)
Received: from frv156.fwdcdn.com (frv156.fwdcdn.com [212.42.77.156])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4BE3E10F978
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 18:31:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; q=dns/txt;
 d=ukr.net; s=ffe;
 h=Content-Type:MIME-Version:Message-Id:To:Subject:From:Date
 :Sender:Reply-To:Cc:Content-Transfer-Encoding:Content-ID
 :Content-Description:Resent-Date:Resent-From:Resent-Sender
 :Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References
 :List-Id:List-Help:List-Unsubscribe:List-Subscribe:List-Post
 :List-Owner:List-Archive;
 bh=IkR0VLu9I9FZPJdWJmruyI19W26A05tPSupQf4qwVlw=;
 b=ieCNETLOlazws7ap+mXKCbNdss9wcBPcK3xPptZx2Xah66HfcQfTAE8hFbYSbu
 AGVBtHdyb1O0EgUxH3fJwRBZicoCSVG7kxSH6U9lorDaBjkj3uN9EoOKjsev2+ZW
 FL7bPzUCIkdM7teBvzxzQ05xacDkWOp6q/tdsjEhzCdzg=;
Authentication-Results: IP=109.86.87.67; mail.from=ken20001@ukr.net; dkim=pass;
 header.d=ukr.net
Received: from [109.86.87.67] (helo=ping.eml)
 by frv156.fwdcdn.com with ESMTPSA ID F0ERbD-xq6oWnGq0b;
 Mon, 21 Dec 2026 20:31:12 +0200
From: Yevhen Kovhar <ken20001@ukr.net>
To: Hans de Goede <hansg@kernel.org>
Cc: dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] drm/panel-orientation-quirks: Add quirk for Lenovo Tablet
 10
In-Reply-To: <auto.1796422945.625278000.jfv9rcex@ukr.net>
References: <auto.1796422945.625278000.jfv9rcex@ukr.net>
Content-Type: text/plain; charset=UTF-8
Authentication-Result: IP=109.86.87.67; mail.from=ken20001@ukr.net; dkim=pass;
 header.d=ukr.net
Date: Mon, 21 Dec 2026 20:31:12 +0200
Message-Id: <auto.1797877872.585719000.hcibvm6k@ukr.net>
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
X-Spam-Status: No, score=-0.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Friendly ping on this patch.

Note: my previous mail had a placeholder "Your Name" in the From header;
my real name matching the Signed-off-by line is Yevhen Kovhar.
Should I resend this as a clean v2 generated via git format-patch, or is
it fine as-is?

Thanks!

