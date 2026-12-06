Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E53C8606A336
	for <dri-devel@archiver.kernel.org>; Tue,  8 Dec 2026 15:44:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dC5aTlkU
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6A3C110FBF3;
	Tue,  8 Dec 2026 15:43:57 +0000 (UTC)
Received: from mail-pl1-f171.google.com (mail-pl1-f171.google.com
 [209.85.214.171])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C7B5310E168
 for <dri-devel@lists.freedesktop.org>; Sun,  6 Dec 2026 05:32:34 +0000 (UTC)
Received: by mail-pl1-f171.google.com with SMTP id
 d9443c01a7336-2f02ee04378so21220675ad.1
 for <dri-devel@lists.freedesktop.org>; Sat, 05 Dec 2026 21:32:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796535154; x=1797139954; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=l50nNNcQUIDEwBnbIYtOULdZbbYsfYrc+vrKlLpWWIk=;
 b=dC5aTlkUy1+hk3TBV4oZEIj9qx3Y71cnUQBp+d9T4AQSQVb20FEVWojcKc4MPlYxco
 etmHIi1N+aFoPbGkplo08rZdKliUJJRAC/PeN9RjkY+fqLtKYQrWCcAETliT7yXHZ5tc
 I+jZQ9Y5u64/R8cLbRO8uJ1ON+VIxmd/3pdzoTh/FNluhqT2fiXWOgHcL7vOWgyM0HPC
 XpoT4qZbj0s542acahSJiig/AzxuKmeYz4KSRm7U2podiG+nk2oWfOHs58CEtTkhyR1O
 GUMnYjPNY+LwMgdNWmpTwq3FQxAvhXwjpposihEc0d5qh+3M5EqtQEHngi617U466R7o
 L96w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796535154; x=1797139954;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=l50nNNcQUIDEwBnbIYtOULdZbbYsfYrc+vrKlLpWWIk=;
 b=IHWbiX7W5diCHvEbPnmxK2wAJXQRBquMQFZSY26YHHxZZwBsJyGIUSUcYT+kD4uNFL
 wLXBc5WeYi7WMZ49JDcu2ZNTFfLrxIEhVcX2M6LCylO3ZvPHMCqQ1PJomc0059eNNrsM
 UyLuVNWfnSyUDBICsX0G/g2WTfSkqutuEqzKcbJn1UZnnU82Ep6RLoa4A0WC8WmW+cuW
 JpZK+xxWmezdczT9napU/ISiAA1qOVrKBfVE88no0Txm3PctVXKwePoAJ+Tb0p/Nj1Pg
 zr2VTNrltxaZ/Vi3xzk+oTnGam0toVavtcedXb1crQnVIOCE62PCXvYbH9YkkPm/p/Vz
 Sv8Q==
X-Forwarded-Encrypted: i=1;
 AL+hErGsf7w03LupJQwcLbqMgZvMmm9rUyWy/IBN7qHBFpg0vyKnzlsfUolyuigQ6kM8Fx1GTAAxYKnMXe4=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uE6c5BHr/T9rntnJAc9KeFjE6+nG3JjAJ4tFTOVGXj2O1KSQYfN
 goFLT+aZIQHZHujT0fJu23GAcxlJcI7Cqa4yk3Nql9ftd7IHiPZxc5bsZO+BcgE1
X-Gm-Gg: AZFdTZcx951184KSFuF06PyOi2ElUOVD6xyHRJ3etFfnOL173xn9DIQuVAZHDQCieZL
 RZRECuVtGWF5vHt0vFZy1AbS0BXVztEP32V02+MARAzCYXEzC5YFKb9jTP7moK6L3R/XAKS0qQz
 6Q68OWh9DTBm4kOddyQf/sPUrtIvkyNIxTJKa7gTjtmbCIwiQBOOOtZvE6mR1vwp2zOC0z8swci
 v5K3q/BwZbbZsIgAnMrWSJp2iS+f1hkm/gG+ya78+CuHRKAUx7W7TWE9Qt9lXhB2p1DRLQRuW8Z
 6TD6l+eDDykSL4zcNHUsE0kSAzQJrbaTxxSt+ENsfHOeUsCJ3/qTDIZ1UUyGDKLIhCndwTB71c7
 ghDOMkkDer0vHqjFaG8nh9dA1julBF+Mdcvwem2pQeTuRYO8LY2wEzcrNi26gogFjXGf6vnKxec
 wlXpooaWrCFYDDxEsI9aKP3npBrIl3YPp0L8OViAlVA5/3NBtiN0vdKPLn0lzaDFE7gA719Oz5V
 SKOMNr8NTCCUzwScfeWUs7VyWQk2s2I7+hcUAT2FQIRZE1sOtF3U8asEGSU1PDp2aMASH17tdXT
 BdiUCBaklHFyAcyMDJT8VNG8ULCm08DlTBPELkt2XQWsoR2WxoUlbbztHINXFfZUqu+JNKShi4n
 AERJ+J4vAxJ9okK1lJPw=
X-Received: by 2002:a17:903:2286:b0:2ed:3e3d:f0ea with SMTP id
 d9443c01a7336-2f1ba131ac2mr77760555ad.20.1796535154258; 
 Sat, 05 Dec 2026 21:32:34 -0800 (PST)
Received: from LDYT9Q2G2M.fudan.edu.cn ([2a09:bac5:cad4:154b::21f:db])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f1b78faa28sm32811875ad.19.2026.12.05.21.32.30
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Sat, 05 Dec 2026 21:32:33 -0800 (PST)
From: Zhiqi Zhang <zhiqizhangg@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 "Rafael J . Wysocki" <rafael@kernel.org>, Mark Brown <broonie@kernel.org>,
 Srinivas Kandagatla <srini@kernel.org>
Cc: Zhiqi Zhang <zhiqizhangg@gmail.com>, Danilo Krummrich <dakr@kernel.org>,
 Johan Hovold <johan@kernel.org>, Liam Girdwood <lgirdwood@gmail.com>,
 Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>,
 dri-devel@lists.freedesktop.org, driver-core@lists.linux.dev,
 linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org,
 stable@vger.kernel.org
Subject: Re: [PATCH v3 1/2] component: release match data on add failure
Date: Sun,  6 Dec 2026 13:32:26 +0800
Message-ID: <20261206025500.37999-1-zhiqizhangg@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261206024833.37825-2-zhiqizhangg@gmail.com>
References: <20261206024833.37825-1-zhiqizhangg@gmail.com>
 <20261206024833.37825-2-zhiqizhangg@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Tue, 08 Dec 2026 15:43:15 +0000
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
	SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thanks for the review.

The double put would happen if the older per-codec match allocation
patches were applied on top of this core change, but v3 supersedes those
per-codec patches.  This v3 series is based on current master, where
pm4125, wcd937x and wcd939x do not drop rxnode/txnode after
component_match_add_release() failure.

So the submitted v3 series does not introduce that double of_node_put().
The old per-codec patches should not be applied together with this core
fix.

I agree that documenting the ownership rule would make the contract
clearer: once compare_data is passed with a release callback,
component_match_add_release() owns releasing it even when adding the entry
fails.  I can send a v4 with a kernel-doc clarification if preferred.

Thanks,
Zhiqi
