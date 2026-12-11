Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42247606A6A0
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 12:28:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=sudmix.de header.i=@sudmix.de header.a=rsa-sha256 header.s=rsa2 header.b=Rm5qGprC;
	dkim=pass header.d=sudmix.de header.i=@sudmix.de header.a=ed25519-sha256 header.s=ed2 header.b=l+vh/MSP
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8C1ED10E994;
	Fri, 11 Dec 2026 12:28:01 +0000 (UTC)
Received: from mailrelay-egress1.pub.mailoutpod2-cph3.one.com
 (mailrelay-egress1.pub.mailoutpod2-cph3.one.com [46.30.211.176])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E7CC410EB99
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 12:27:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; t=1796992072;
 x=1797596872; d=sudmix.de; s=rsa2;
 h=content-transfer-encoding:content-type:in-reply-to:from:references:cc:to:
 subject:mime-version:date:message-id:from;
 bh=xid0Qmcm8OT/eQ8f7T4IS8XLKm8yMY726R9pqVorPtc=;
 b=Rm5qGprCJM9p32e/ReRnqmzdUtXneYMIJVAQFSRX9FIw+2/YcS+wgEkRizXpzQzazS7gMN7UG/zNZ
 iBIkZJhuoM7KhOvrRByPDNmr4Q07Ipy3FyAuz3vIXVGcW4sRDwq3KpK7AALAGoVtkx/2NCzNlKaiZM
 h/+9SFDkAa8ul8X+CXMmoKkAUOfofMp2E8J+4sUxU/mU6qOPqT2XX6uCsotHotNnMFTqZxlqDNI7s7
 TMGTF1WPghIzIpqr79eDT5QNY92aqCPCyjLQesqnjQ5MXj5vuuLIUTCn2UmMIrFIAbU+fQBosZPKPh
 teWTjMz9FUShT3A3DtOEyHpm2hWpmxw==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; t=1796992072;
 x=1797596872; d=sudmix.de; s=ed2;
 h=content-transfer-encoding:content-type:in-reply-to:from:references:cc:to:
 subject:mime-version:date:message-id:from;
 bh=xid0Qmcm8OT/eQ8f7T4IS8XLKm8yMY726R9pqVorPtc=;
 b=l+vh/MSPJsvWWvB9pIj11nZM5PRwce7SC7sJQE1BrVGU5iRqMeX+hoK95eTT601JWPT/ajrhA+BwK
 yTymTQ4Bg==
X-HalOne-ID: 48421942-f55e-11f1-8fde-5feea43acd8c
Received: from [192.168.0.225] (unknown [94.31.108.188])
 by mailrelay6.pub.mailoutpod2-cph3.one.com (Halon) with ESMTPSA
 id 48421942-f55e-11f1-8fde-5feea43acd8c;
 Fri, 11 Dec 2026 12:27:51 +0000 (UTC)
Message-ID: <cee38e44-185e-48b4-a45d-8beb499048bb@sudmix.de>
Date: Fri, 11 Dec 2026 13:27:53 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] drm/nouveau/gsp: skip address-only I2C starts with MOT on
 GSP-RM
To: David Airlie <airlied@redhat.com>
Cc: Lyude Paul <lyude@redhat.com>, Danilo Krummrich <dakr@kernel.org>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 dri-devel@lists.freedesktop.org, nouveau@lists.freedesktop.org,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
References: <20261021-nouveau-edid-segment-v1-1-101dd5aa3ecd@sudmix.de>
 <c6120042-0982-4a19-a90b-6459e3ae4ad9@sudmix.de>
 <CAMwc25pJqDz5fn=zumNfFCzYfGRAKHK7JRMU_+Gfep4w6xmc7w@mail.gmail.com>
Content-Language: en-US
From: Joe Finzel <joe@sudmix.de>
In-Reply-To: <CAMwc25pJqDz5fn=zumNfFCzYfGRAKHK7JRMU_+Gfep4w6xmc7w@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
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
X-Spam-Status: No, score=-7.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 7, 2026 at 11:59 AM Dave Airlie <airlied@redhat.com> wrote:
 > I applied this, does it affect needing this?
 >
 > commit 06bb2e5c71e9983519929a8482bea89da6d80ad8
 >     drm/dp: keep MOT set between messages when no_zero_sized is set

Not on its own: nouveau_connector_create() still sets no_zero_sized
only for GB202 and newer, so on my GA104 the helper still sends the
address-only start that GSP-RM turns into a stop.

Together with your "nouveau/connector: set no zero sized all
displayport on nouveau" it should: then there are no address-only
requests at all, and MOT stays set from the segment write to the
read, which is what NVIDIA's DP library does. I'll test that
combination on the RTX 3070 Ti with the AW2723DF and report back. If
block 2 reads correctly with it, my patch can be dropped.

thanks,
Joe
