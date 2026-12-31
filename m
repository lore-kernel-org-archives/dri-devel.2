Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B494606A31F
	for <dri-devel@archiver.kernel.org>; Sat,  2 Jan 2027 10:48:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=thelittleman.net header.i=@thelittleman.net header.a=rsa-sha256 header.s=20140415-thelittleman header.b=V6gUKAvT
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9BDE710E72D;
	Sat,  2 Jan 2027 10:47:59 +0000 (UTC)
Received: from mail.thelittleman.net (mail.thelittleman.net [91.99.148.243])
 by gabe.freedesktop.org (Postfix) with ESMTPS id EB7F110E69E;
 Thu, 31 Dec 2026 19:16:46 +0000 (UTC)
Received: from mail.thelittleman.net (localhost [127.0.0.1])
 by mail.thelittleman.net (Postfix) with ESMTPSA id 858815F484;
 Thu, 31 Dec 2026 19:16:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=thelittleman.net;
 s=20140415-thelittleman; t=1798744605;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=Kc/yRkoWrGfFM85I7csMmoPothWh/lgAVvQGDig60/k=;
 b=V6gUKAvTW5NJ+Aaq6Nz8t/r5abUEjorQpYLv9tNWO4vt//EhkYh6c9dtyJE1I++E/v57Jf
 h9ax6amCbEmgeJhdWqQ6zIxV6BxV5QdEG4GpkI1JdJxloCj0am95/X3YWaWZtprcuyOpb/
 jQaHptXgKsoEjbImlvvgX7MhkuIEPTc=
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 31 Dec 2026 13:16:45 -0600
From: "David R. Hedges" <linuxdev844@thelittleman.net>
To: sashiko-reviews@lists.linux.dev
Cc: dri-devel@lists.freedesktop.org, nouveau@lists.freedesktop.org, Lyude
 Paul <lyude.paul@maintainer.cc>, Danilo Krummrich <dakr@kernel.org>
Subject: Re: [PATCH v2 4/6] drm/nouveau/dp: restart lost links with a modeset
 on GSP-RM
In-Reply-To: <sashiko-outbox-292080@kernel.org>
References: <20261229-nouveau-dp-relink-v2-0-7dd29fe01bb8@thelittleman.net>
 <20261229-nouveau-dp-relink-v2-4-7dd29fe01bb8@thelittleman.net>
 <sashiko-outbox-292080@kernel.org>
Message-ID: <ca011f61ae4b4edb52f10d0aef47b6cb@thelittleman.net>
X-Sender: linuxdev844@thelittleman.net
Content-Type: text/plain; charset=US-ASCII;
 format=flowed
Content-Transfer-Encoding: 7bit
X-Mailman-Approved-At: Sat, 02 Jan 2027 10:47:58 +0000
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
X-Spam-Status: No, score=-5.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026-12-29 08:47 +0000, sashiko-bot@kernel.org wrote:

> Does this recovery path silently drop DisplayPort MST link loss on 
> GSP-RM?

Yes. On GSP-RM a lost MST link is left as it was before this series,
when the link check didn't run at all: the root connector probes as
disconnected in MST mode, and the CRTCs are on the MST connectors.
Restarting it would take a single commit resetting every CRTC on
the topology, as you say. Without GSP-RM, MST links get the in-place
retrain back. I have no MST hub to test with, so v3 only says this
in the commit message.
