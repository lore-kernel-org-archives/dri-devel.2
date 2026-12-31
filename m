Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9AEF1606A31F
	for <dri-devel@archiver.kernel.org>; Thu, 31 Dec 2026 19:46:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BaURrTNr
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0F92910E738;
	Thu, 31 Dec 2026 19:46:21 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7B97710E6B7;
 Thu, 31 Dec 2026 19:46:10 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 64AF74178C;
 Thu, 31 Dec 2026 19:46:10 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1813A1F000C4;
 Thu, 31 Dec 2026 19:46:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798746370;
 bh=8pmk8vq3/ujLFirONd3z+DyiV/hGFUcfXjScUmdDP+k=;
 h=Date:Subject:Cc:To:From:References:In-Reply-To;
 b=BaURrTNrbcoJ5AZQxCmgadCNuj4zJ2ggCQPHd6Yz2PXZ5KJRybqMQNaAPmc3dZhxU
 UIEOhv4+XGF/xnUjoHPE52wLqvnJYk8mADTecndIPMoiZiv669moDu+8PrtYIUfULK
 zXwmD6aDloioyy9wUN2nYMfKQoimAuOxr+a0Ikyx8Bo51aKOAVzBqFbZL0honmqwON
 u1vJh9R/lSXrve0nzwuIau+13qdfO5ebCJDLAKARwLspDkzuM2TBnNw9t8k1v/PfU9
 zHvtsFTGM0XfzMzEE3Zjp62B4Eu4plMwubZEaNuWAjSu/7cR3L+j28IVB1Fl0YPe6L
 9J5AEvrOqjEIA==
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Thu, 31 Dec 2026 20:46:06 +0100
Message-Id: <DNZ6DD83R6O6.2EXKPXFY0VH92@kernel.org>
Subject: Re: [PATCH v4 0/2] drm/nouveau: Fix memory leaks in debugfs and
 hwmon init error paths
Cc: "Lyude Paul" <lyude.paul@maintainer.cc>, "Maarten Lankhorst"
 <maarten.lankhorst@linux.intel.com>, "Maxime Ripard" <mripard@kernel.org>,
 "Thomas Zimmermann" <tzimmermann@suse.de>, "David Airlie"
 <airlied@gmail.com>, "Simona Vetter" <simona@ffwll.ch>, "Guenter Roeck"
 <linux@roeck-us.net>, <dri-devel@lists.freedesktop.org>,
 <nouveau@lists.freedesktop.org>, <linux-hwmon@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>
To: "liupeng" <liupeng01@kylinos.cn>
From: "Danilo Krummrich" <dakr@kernel.org>
References: <20261009115151.13877-1-liupeng01@kylinos.cn>
 <20261231033052.20929-1-liupeng01@kylinos.cn>
In-Reply-To: <20261231033052.20929-1-liupeng01@kylinos.cn>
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
X-Spam-Status: No, score=-6.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu Dec 31, 2026 at 4:30 AM CET, liupeng wrote:
> Gentle ping on this series.

I've picked up the first patch, the second one seems unnecessary,
nouveau_drm_device_fini() in nouveau_drm_device_init() should cover cleanup
already.

(I very much dislike that a lot of functions in nouveau do not have a
self-contained cleanup.)

Please make sure to not send new patch versions as reply to previous ones.

Thanks,
Danilo
