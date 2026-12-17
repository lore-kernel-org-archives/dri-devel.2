Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5AF39606A33A
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 08:34:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sA2UgsJY
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3FA8A11299B;
	Fri, 18 Dec 2026 08:34:26 +0000 (UTC)
Received: from mail-vk1-f176.google.com (mail-vk1-f176.google.com
 [209.85.221.176])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D6AF510EE24
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 18:18:45 +0000 (UTC)
Received: by mail-vk1-f176.google.com with SMTP id
 71dfb90a1353d-5f03b2e8479so343912e0c.3
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 10:18:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797531525; x=1798136325; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=aH2Lbc57884xlIuYcf2y8ZmbIgPTiD9BGLoAH2GKxWs=;
 b=sA2UgsJYvlmVafha6i5DBJa6gIB1XJhKvPhzCxY6S5xfV8Wd0u/dG3kTmOdnwd2Qyw
 w/XAgqEdRjWe8XhhwTuDxhqg/Vu9Vmvsg+tgbQ2W0wjMN9iIWcauSqFupZ0p0karkzIC
 CX+CldbGEqy4UFW7kQ4cWBge3QmUDL2rCANnjs4acr111Uj+vOIc5pkUlk65mgWMTvLn
 3IbP+FW5UHUQn7qqKWI05tIb7/gnoVsZB6vAgCd7IwUdIi2TMk5vbU4I8oKDNHdXZE5O
 0FdD0YIMVL7wk9B0Iq270HByeGfKHKDrGJQElX4akX9fEqWXdBuQShAZx5cXmtlwBXvu
 ZqXw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797531525; x=1798136325;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=aH2Lbc57884xlIuYcf2y8ZmbIgPTiD9BGLoAH2GKxWs=;
 b=h44XM7e9UuYFngZGbf9W3DEuUVIpa437cR27b6jVOccTiqrwio5G6qh3vLBQ5fYn0J
 bnYpjdvflu7Zm2ex3LRBYRIWWkurUgnLAgvHHNYFjpYtYMPmJv45ek/3bQ1wFNQz9Jfs
 +CjcpJQwgXJq7+wbz7xr9Qqw9LwTV8MukEBqrjHZ6tynmrA0lBkuOKvLItWmuvM0RY0U
 CG3D7nOME+VCMGMvsRdWjZAGKK/5TWdDHQJtxp1vUK5dxQAup7Rz/rXymmjjxoATjX6u
 34AuuJEZQtyUavT1HByRKrK/mE4urIDSTIizI6Utg9Qfvhl14eUIduEpXhN6H/ovrLYE
 XxNg==
X-Gm-Message-State: AB4q+uHE9REVJJgMx4fiweWa+g4Tx6y/juMgNJn2OywDLG7ARtRqK8gd
 3rHe85858o70lZgGvTmcG4Mkw/R1CHDo7tiwPKYMkLeHsvLnq7oC0dJm
X-Gm-Gg: AZFdTZd0KRRCDnpfZ5E5zKDOa+AuEgqwO83w4RV6X2QCTtUc8YZ3Kij+S2VXpsi1+dW
 AUroLNTapiepDzM9V4L0zhSy1S5raoXpPVN9XOAuR9GEqFbAiPcGgR808uGrjhlsmGHCIB+OFXq
 9p+FzDqaiWTn2IkczFHDUwka1UKWuGXx6I6lpWLKLrRwzdOH/eO+hisYieTWxzr7XTN2qM1ptqi
 dXDteVAYtqotX/jvNgwpHr30xSWwYFHymzjseSNz/UulzsT7zrZBBY6pN59EgA+nr8MzVCJAy1l
 yXMMO17Umg7nOIXe2ah0XudS1g8wGZ5wWVZHLrejRpA/fU34aya+g/wyHvXq9IzTOi5ErN9BX0+
 T87qQ8ahbikZ+5BcocmB+97Gd8GYNVD9JO8Dz3igVTGgraEH0qiPxxGjjf1GT5reUeTy679dcl3
 6894uOH0gUqg4O22qUJ4a5pPLY6zfcGiqW+JE2XqzKG+znKZRZr0YpQQU5roFDcNvIAs/XRNFqQ
 bPnCBaXjs5H+5q3rvW8pygkmgAANjJZmym+IInrKlnyPrWoSFMkNrPTvh9lC1DPAx+XBC0BMuUX
 yUZrLYzmKRv1+hsm9tteJo7Jw1ESPrAkHzia66SJu+r+XOd/YvvJHsY/K56zByve363VQC/05H1
 nvkC3SSe8O+cP3ht+ZzNMxOpj9KeJs82uusJba4QYhxQ=
X-Received: by 2002:a05:6122:e213:b0:5e9:731b:84f3 with SMTP id
 71dfb90a1353d-5f1bfb81623mr1484625e0c.12.1797531524572; 
 Thu, 17 Dec 2026 10:18:44 -0800 (PST)
Received: from ?IPV6:2607:fb90:7605:cbc2:8297:551:6287:3547?
 ([2607:fb90:7605:cbc2:8297:551:6287:3547])
 by smtp.gmail.com with ESMTPSA id
 71dfb90a1353d-5f1a1b1ae66sm2640681e0c.13.2026.12.17.10.18.43
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Thu, 17 Dec 2026 10:18:44 -0800 (PST)
Message-ID: <70cb2066-524e-404f-a08c-39e273b2a72e@gmail.com>
Date: Thu, 17 Dec 2026 14:18:40 -0400
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Betterbird (Linux)
Subject: Re: [RFC PATCH 0/2] drm/nouveau/gr: Try R580 firmware on GV100
To: Timur Tabi <ttabi@nvidia.com>,
 "lyude.paul@maintainer.cc" <lyude.paul@maintainer.cc>,
 "dakr@kernel.org" <dakr@kernel.org>
Cc: "dri-devel@lists.freedesktop.org" <dri-devel@lists.freedesktop.org>,
 "nouveau@lists.freedesktop.org" <nouveau@lists.freedesktop.org>,
 "airlied@gmail.com" <airlied@gmail.com>
References: <179726111635.85809.18138761194638772466@gmail.com>
 <7dabdca9f391926580a63ca7051897acafb255e8.camel@nvidia.com>
Content-Language: en-US
From: jed <jedacev07@gmail.com>
In-Reply-To: <7dabdca9f391926580a63ca7051897acafb255e8.camel@nvidia.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Mailman-Approved-At: Fri, 18 Dec 2026 08:34:25 +0000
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
X-Spam-Status: No, score=-3.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Timur,

Thanks for getting back to me. Just to clarify, I'm targeting the 
standalone FECS and GPCCS firmware on GV100 here. Nouveau doesn't use 
GSP-RM on Volta, which is why I went with R580, the last driver branch 
supporting it.

The twelve files would add about 83 KiB uncompressed. The images 
currently in linux-firmware date back to August 2017, while the ones I 
found in 580.196.11 date to January 2025.

Would NVIDIA be willing to publish those images? I had a look at 
extract-firmware-nouveau.py, but it appears to target GSP-RM. Is there a 
separate tool for extracting firmware for pre-Turing GPUs?

Thanks, jedace07

On 12/17/26 1:49 PM, Timur Tabi wrote:
> On Mon, 2026-12-14 at 11:11 -0400, jedace07 wrote:
>> Hi Lyude and Danilo,
>>
>> Would you be open to shipping the GV100 graphics firmware from NVIDIA
>> 580.196.11 alongside the current files? Is there a preferred naming
>> scheme for a second set, and can NVIDIA publish it in linux-firmware?
> So I'm the person responsible for submitting firmware images to linux-firmware, although
> technically I've made all the tools available for anyone to do that.  It would be up to the
> linux-firmware maintainers if they want to accept images from someone outside Nvidia.
>
> These images are about 90MB combined, so we are very hesitant to upload newer images unless
> there is a really compelling reason.  The way Linux currently handles firmware would mean that
> these images would also need to be on the initrd, which is already gotten too big.
>
> Keep in mind that updating Nouveau to use something newer than r570.144 is a lot more work than
> you think.  Yes, you can use AI to automate most of it, but there are all sorts of hidden
> gotchas in the GSP-RM firmware itself that need to be rooted out via extensive testing.
>
> Having said that, I would recommend that you jump to r610 if possible.  This is the last version
> of GSP-RM that doesn't use the new GMCAPI.
>
> Dave Airlie has told me that he has a hacked-up version of Nouveau that supports r610.  I
> haven't tried it, but if the community wants to move Nouveau to a newer version than r570, my
> opinion is that it really should be r610, not r580.
