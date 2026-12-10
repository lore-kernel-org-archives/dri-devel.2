Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C080C606A329
	for <dri-devel@archiver.kernel.org>; Thu, 10 Dec 2026 15:42:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=aJRhWZ/u
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2D3F410ED07;
	Thu, 10 Dec 2026 15:42:41 +0000 (UTC)
Received: from fanzine2.igalia.com (fanzine2.igalia.com [213.97.179.56])
 by gabe.freedesktop.org (Postfix) with ESMTPS id F395110ED07;
 Thu, 10 Dec 2026 15:42:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=igalia.com; 
 s=20170329;
 h=Content-Transfer-Encoding:Content-Type:From:Cc:To:Subject:
 MIME-Version:Date:Message-ID:From:Reply-To;
 bh=8orSEr1MAgzqnyGstddpa3ks64BVnt2GCmkECYEfPjw=; t=1796917354; x=2112277354; 
 b=aJRhWZ/uSZCFJYQ5EcXq0vR2t3avoyM3klriohj/NZMz6ulZ9GlERV/Y3JNarkfKX6LtC6eiqf2
 0HfFiFjbhrfxaaF5Z2WUOMVV9uBnrllBiMP672TeEB5UdAw/DWahytPVHh+cgOcOJZJ9p+aivVBi5
 zZJFObrQJaWMpRm7dQCkGe8l1ZEc54Bc6b5FiDECq2RNeLt0bNW3zNPslk2k05Kez2NsNn1w3lMZ6
 5dhQnl04QZI/iQqp1ZLEQwGsrUp7yW3Nw+9+hTvfP0TWgs0ElofLiFHJYKdjKO/4MSpfsxMDg+y71
 t6tYuecdKf3C3SxJacE4KEbd1oD3XMyuqHZQ==;
Received: from [81.79.79.1] (helo=[192.168.0.116])
 by fanzine2.igalia.com with esmtpsa 
 (Cipher TLS1.3:ECDHE_X25519__RSA_PSS_RSAE_SHA256__AES_128_GCM:128) (Exim)
 (envelope-from <tvrtko.ursulin@igalia.com>)
 id 1xbgHw-00000004Tfc-2xkP; Thu, 10 Dec 2026 16:42:32 +0100
Message-ID: <65160cd4-005e-462b-940c-49c9a78d9d60@igalia.com>
Date: Thu, 10 Dec 2026 15:42:31 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 1/2] drm/etnaviv: Release context id on failure
To: Christian Gmeiner <christian.gmeiner@gmail.com>
Cc: dri-devel@lists.freedesktop.org, kernel-dev@igalia.com,
 Lucas Stach <l.stach@pengutronix.de>,
 Russell King <linux+etnaviv@armlinux.org.uk>, etnaviv@lists.freedesktop.org,
 stable@vger.kernel.org
References: <20261203143607.7351-1-tvrtko.ursulin@igalia.com>
 <72b87606-92bb-4979-b56f-fce1c7684846@igalia.com>
 <CAH9NwWdVrzAgdmqdP9pcdzKUuRb4zjJRe7VWf2vSqaJ6Q95SwA@mail.gmail.com>
 <CAH9NwWeM5qLYZGs-_eO=YMY=NRb4SdjE9YqJC9Hy7P+cqYYv-Q@mail.gmail.com>
Content-Language: en-GB
From: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>
In-Reply-To: <CAH9NwWeM5qLYZGs-_eO=YMY=NRb4SdjE9YqJC9Hy7P+cqYYv-Q@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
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
X-Spam-Status: No, score=-11.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,HK_RANDOM_FROM,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On 09/12/2026 20:24, Christian Gmeiner wrote:
>>> Gentle reminder if anyone is anyone on the entaviv side would be able to
>>> give these fixes a smoke test and r-b.
>>>
>>
>> Sure, I will start with the smoke test.
>>
> 
> Reviewed-by: Christian Gmeiner <cgmeiner@igalia.com>

Thanks a lot, pushed to drm-misc-fixes!

Regards,

Tvrtko




