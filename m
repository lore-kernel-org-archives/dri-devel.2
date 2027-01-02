Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38359606A31F
	for <dri-devel@archiver.kernel.org>; Sat,  2 Jan 2027 17:15:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=jakobsson.io header.i=@jakobsson.io header.a=rsa-sha256 header.s=rsa1 header.b=VJkhCOaZ;
	dkim=pass header.d=jakobsson.io header.i=@jakobsson.io header.a=ed25519-sha256 header.s=ed1 header.b=LE/bt7os
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A39B810E148;
	Sat,  2 Jan 2027 17:15:53 +0000 (UTC)
X-Greylist: delayed 963 seconds by postgrey-1.36 at gabe;
 Sat, 02 Jan 2027 17:15:47 UTC
Received: from mailrelay-egress15.pub.mailoutpod2-cph3.one.com
 (mailrelay-egress15.pub.mailoutpod2-cph3.one.com [46.30.212.34])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 54A1710E148
 for <dri-devel@lists.freedesktop.org>; Sat,  2 Jan 2027 17:15:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; t=1798909181;
 x=1799513981; d=jakobsson.io; s=rsa1;
 h=content-transfer-encoding:mime-version:references:in-reply-to:message-id:date:
 subject:cc:to:from:from;
 bh=DrMNSKAsX1L4z526CLrp+y28RFIxwq2fIBqmo06DCN4=;
 b=VJkhCOaZxeJaNSw0oXDQL6V7VpK4pMVOVeWSZZcW9r9b48OY1qRtdbREvMQLUy+71crbiOnYmgfXc
 uYyKHNHUuyba/pijAf1MBG/1n5EC1ql2Qn3U85qt3LTT04MLQbHRDQ4uzM7S+uH6Tf6EAcv9gHYgUk
 GFyBKlJfyS0VnQZCiFPQy4LUfcsM5PtSjcIaB8QRUb8vatFSITnZgwCd5Mup+g1KMreznVx+8rGyF+
 h0jSqN7dFecG0W2cG78IMbG8r44dmUGfciafW4awf7vmaGfdhqzXBUxeJqCyuIRqR2MFfd1qq+ZB4v
 bAWS2HFkeThfLcBRKu5/tZIxq1d9C9w==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; t=1798909181;
 x=1799513981; d=jakobsson.io; s=ed1;
 h=content-transfer-encoding:mime-version:references:in-reply-to:message-id:date:
 subject:cc:to:from:from;
 bh=DrMNSKAsX1L4z526CLrp+y28RFIxwq2fIBqmo06DCN4=;
 b=LE/bt7osjzrHWe+KqjTff5hqKaPjOx0qi8oEV+6MCLUqESTe8MjiS/K1SvIepj4LFGPj00dpjG2hS
 i4T08LUDQ==
X-HalOne-ID: e58d03ce-06cd-11f2-8092-c1882f71a288
Received: from localhost (78-70-224-64-no600.tbcn.telia.com [78.70.224.64])
 by mailrelay4.pub.mailoutpod3-cph3.one.com (Halon) with ESMTPSA
 id e58d03ce-06cd-11f2-8092-c1882f71a288;
 Sat, 02 Jan 2027 16:59:40 +0000 (UTC)
From: Patrik Jakobsson <patrik@jakobsson.io>
To: Gabriel Gama <operatingsystemsdepression@gmail.com>
Cc: patrik.r.jakobsson@gmail.com, maarten.lankhorst@linux.intel.com,
 mripard@kernel.org, tzimmermann@suse.de, airlied@gmail.com,
 simona@ffwll.ch, dri-devel@lists.freedesktop.org
Subject: Re: [PATCH] drm/gma500: Silence unnecessary backlight log
Date: Sat,  2 Jan 2027 17:59:40 +0100
Message-ID: <20270102165940.133069-1-patrik@jakobsson.io>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210012254.23577-1-operatingsystemsdepression@gmail.com>
References: <20261210012254.23577-1-operatingsystemsdepression@gmail.com>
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
X-Spam-Status: No, score=-13.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, 09 Dec 2026 22:22:54 -0300, Gabriel Gama wrote:
> The LVDS backlight logs the PWM value every time brightness is set,
> even if it hasn't changed
>
> Move the message to debug level so routine brightness updates don't
> fill dmesg
>
> Signed-off-by: Gabriel Gama <operatingsystemsdepression@gmail.com>

Applied to drm-misc-next

Thanks
Patrik
