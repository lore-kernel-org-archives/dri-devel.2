Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4AA73606A332
	for <dri-devel@archiver.kernel.org>; Mon, 21 Dec 2026 11:12:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Wyz3tPON
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id AC96810E0EB;
	Mon, 21 Dec 2026 11:11:56 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id BF81010E0EB
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 11:11:50 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 90C18446F9;
 Mon, 21 Dec 2026 11:11:50 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EA5031F000DA;
 Mon, 21 Dec 2026 11:11:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797851510;
 bh=t2voZJYX7ieINUhyqBbQaavTOU/E/rsKlnAttGvpejE=;
 h=Date:From:To:Cc:Subject:References:In-Reply-To;
 b=Wyz3tPONXYPlg8Xfk6zI7zlMvswQ84mYK2IJXUp8VBx3AMUWOT/uLTIpROm4l3E2i
 2OwPMJ06GzSG5HENQ9DVSQT7cNru1tbzM8cCwqaMVvnW2GE1ib4yunBmN5rxyQCF8+
 DkkyxIF0O0R4WeyOdRH9JBdZ1nCwPiTXuxqEwMgbgV3XWChmSPpz/tLr96RIYnLey1
 RpHRbE9HHMDYqwUVtzV4OPhJpe+/gyujyWxNoXfote7nWRtlEMZEPeyb4EyEAHVsZH
 ITDTnSJHOT7kIu8pu4xll5Ur/Thl/KiBvM19xbOFJi3Ezr39WZSMz/PHhs4Y6w9Icl
 jLEj6+2Vz37vg==
Date: Mon, 21 Dec 2026 12:11:47 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Pablo Mazzini <pmazzini@gmail.com>
Cc: maarten.lankhorst@linux.intel.com, mripard@kernel.org, 
 tzimmermann@suse.de, airlied@gmail.com, simona@ffwll.ch, robh@kernel.org, 
 krzk+dt@kernel.org, conor+dt@kernel.org, javierm@redhat.com, devarsht@ti.com, 
 dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH 2/3] dt-bindings: display: Add Solomon SSD2677
Message-ID: <20261221-tangible-dachshund-of-reputation-fbe17b@quoll>
References: <20261212224815.548589-1-pmazzini@gmail.com>
 <20261212224815.548589-3-pmazzini@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261212224815.548589-3-pmazzini@gmail.com>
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
X-Spam-Status: No, score=-7.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat, Dec 12, 2026 at 10:48:14PM +0000, Pablo Mazzini wrote:
> The SSD2677 is an e-paper display controller with an SPI interface. Add
> it with the Good Display GDEH0576T81, a 5.76" 920x680 panel as found on
> the Veidoo E7 e-book reader.

Looks like missing supplies. Google suggests at least two.

Best regards,
Krzysztof

