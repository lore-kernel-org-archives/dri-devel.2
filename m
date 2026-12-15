Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A06EB606A31D
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 11:13:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=yandex.com header.i=@yandex.com header.a=rsa-sha256 header.s=mail header.b=cPc4PM3X
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 05CE010E685;
	Tue, 15 Dec 2026 11:13:01 +0000 (UTC)
Received: from forward102d.mail.yandex.net (forward102d.mail.yandex.net
 [51.250.60.162])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7F1EE10FDB1;
 Tue, 15 Dec 2026 11:12:54 +0000 (UTC)
Received: from mail-nwsmtp-smtp-production-main-93
 (mail-nwsmtp-smtp-production-main-93.yp-c.yandex.net)
 by forward102d.mail.yandex.net (postfix) with ESMTPS id 78A8DC010E;
 Tue, 15 Dec 2026 14:12:52 +0300 (MSK)
Received: by mail-nwsmtp-smtp-production-main-93 with ESMTPSA id
 gCW1Y6HWjOs0-trL9g5D0; Tue, 15 Dec 2026 14:12:51 +0300
X-Yandex-Fwd: 1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yandex.com; s=mail;
 t=1797333171; bh=3MgrNjX+f90qGbytUv7yC/8P6TYPneyOr4kA5XojoJU=;
 h=Message-ID:Date:In-Reply-To:Cc:Subject:References:To:From;
 b=cPc4PM3XNfXBY9YQu9xUxPV9izaNpcpe6Jh6WGoggtzFbr3fwKegmHYNSU7hB8NaH
 GgDD/lJicsBzm0oxDZMQ8z91P7iKyFdV0BxDzIvZk8fj2ZoqHkSsrMbP+Cd4Rm6anx
 K1zM5xZAM9srqQEMDLBTB9zNgcYH3+K5apGaxv9A=
Authentication-Results: mail-nwsmtp-smtp-production-main-93;
 dkim=pass header.i=@yandex.com
From: Alex <xnderv@yandex.com>
To: Lyude Paul <lyude.paul@maintainer.cc>, Danilo Krummrich <dakr@kernel.org>
Cc: dri-devel@lists.freedesktop.org, nouveau@lists.freedesktop.org,
 linux-kernel@vger.kernel.org, xnderv@yandex.com
Subject: Re: [PATCH v2] drm/nouveau: idle the channel before destroying an
 engine object via abi16
Date: Tue, 15 Dec 2026 14:12:41 +0300
Message-ID: <20261215111241.20021-1-xnderv@yandex.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261023152332.9420-2-xnderv@yandex.com>
References: <20261023152332.9420-2-xnderv@yandex.com>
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
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Lyude and Danilo,

Could you take a look at v2 when you have a chance? I checked today that
it still applies cleanly to mainline and drm-misc-next. It addresses the
Sashiko review of v1 by draining the channel's scheduler before idling
the channel when VM_BIND is in use.

On my GTX 560 Ti (GF114), I saw two more Chromium hangs after an Ubuntu
kernel update booted the stock Nouveau driver on 7.0.0-42.

Separately, a Quadro 6000 (GF100) owner backported just the ABI16 change
to Ubuntu 7.0.0-43 and reported that YouTube playback stopped stuttering
after rebooting. We don't know whether that symptom had the same cause.

Would a focused VM_BIND test or any other data help with the review?

Thanks,
Alex
