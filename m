Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35AE4606A31A
	for <dri-devel@archiver.kernel.org>; Thu, 24 Dec 2026 12:49:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XUbpNS78
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 84E7010E611;
	Thu, 24 Dec 2026 12:49:14 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D477C10E611
 for <dri-devel@lists.freedesktop.org>; Thu, 24 Dec 2026 12:49:08 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 81FC84094A;
 Thu, 24 Dec 2026 12:49:08 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2E6901F000D9;
 Thu, 24 Dec 2026 12:49:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798116548;
 bh=+i1TZt7EfInWinhokM1n9o+rgxTZxLAKr8fgD7UGKro=;
 h=Subject:From:To:Cc:In-Reply-To:References:Date;
 b=XUbpNS78bHr88XLZueYGlnGf/PnQ+NRICMQD9jUB6gHOkxgxMpzSGCTNbo1e803vA
 kHmjUiponDMndZPJfNCLdqeJXXYkc3ac+d5sLqpPHDNbQ0ZPWyJmTG5qbm4cEl4Ptj
 XTwa6r8HtmNgVYLhwCfN/cEst7vV4cYM+eGPWh4Yaqd0Y3z+lOWoZVeHfra48MZzT2
 M8CEq+i9pplRUar9qjWOW+oCVEKhErMNeddxCYaF+KFAI5wPa5/jExkkqS5dyHkL9y
 zZOchiRCxkms3UwkYv7Bp439VUYiMJoZDwpjfmwaPDAPlnmkyMIDKBD5rdp0YUOfD/
 9tWghrsMqSlfQ==
Received: from traversing.sirena.org.uk (localhost [IPv6:::1])
 by traversing.sirena.org.uk (Postfix) with ESMTP id 023D73C5139D;
 Thu, 24 Dec 2026 12:49:05 +0000 (GMT)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v3 1/2] component: release match data on add failure
From: Mark Brown <broonie@kernel.org>
To: Zhiqi Zhang <zhiqizhangg@gmail.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, rafael@kernel.org, 
 Mark Brown <broonie@kernel.org>, Srinivas Kandagatla <srini@kernel.org>, 
 Danilo Krummrich <dakr@kernel.org>, Johan Hovold <johan@kernel.org>, 
 Liam Girdwood <lgirdwood@gmail.com>, Jaroslav Kysela <perex@perex.cz>, 
 Takashi Iwai <tiwai@suse.com>, dri-devel@lists.freedesktop.org, 
 driver-core@lists.linux.dev, linux-sound@vger.kernel.org, 
 linux-arm-msm@vger.kernel.org, stable@vger.kernel.org
In-Reply-To: <20261206024833.37825-2-zhiqizhangg@gmail.com>
References: <20261206024833.37825-1-zhiqizhangg@gmail.com>
 <20261206024833.37825-2-zhiqizhangg@gmail.com>
Date: Thu, 24 Dec 2026 12:49:00 +0000
Message-Id: <179811654063.962067.7740418254421464829.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=610; i=broonie@kernel.org;
 h=from:subject:message-id; bh=A3uWtRx/DH1D/UQYGpc5Rw2cry9Pbw6EmbDSvAhsvv4=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLJ1Rfb6FkwJnXm26+gfDecQ4Z2RzxK+t3ZG5c3eUz55R
 ekhQYFJHaUsDGJcDLJiiixxWdwv60ter+E7uLANZg4rE8gQBi5OAZiI+TtGhlYGu1k8EiutAsWu
 +6/4mGExca7u1s05q0WuqHtur1Z6do+R4eXcee8Pbp9rVxO7q+hxw8+jbt/nL95y9luB4NLfSXM
 iFnMDAA==
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB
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
X-Spam-Status: No, score=-10.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> component_match_add_release() transfers ownership of compare_data to the
> component core so the release callback can drop it when the match list is
> destroyed.

> Release the compare data on add failure and make
> component_master_add_with_match() return the stored error when it receives
> an ERR_PTR match list.

It loos like people working on a bunch of the existing drivers (pm4125,
wcd937x and wcd939x at least) noticed this issue already and added
handling in the drivers.  If we add this without updating them then
we'll cause double poots there.

-- 
Mark Brown <broonie@kernel.org>
