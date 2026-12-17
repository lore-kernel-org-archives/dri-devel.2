Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7EDA606A32E
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 08:34:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MqB8VN8B
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D43BE112CD3;
	Fri, 18 Dec 2026 08:34:44 +0000 (UTC)
Received: from mail-vs1-f45.google.com (mail-vs1-f45.google.com
 [209.85.217.45])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 465F110F0B3
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 21:37:09 +0000 (UTC)
Received: by mail-vs1-f45.google.com with SMTP id
 ada2fe7eead31-7777fa8f1ccso454024137.3
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 13:37:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797543429; x=1798148229; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=iaPzFWnicNN+5sC4nkQDEW1unZsXqq4aoUaAlmZPzjY=;
 b=MqB8VN8BOI4wrdVbZl/Ugo4VbDWA0l2Z1lkOmULCLtkJcpUOPuhqooUSgOPhCMtyb/
 ukKHp26sxS530LeqpSlMsJlY6mF149yxM0MmK158KoawNoCWTOR6sZHQgPSPIUwaB4UY
 PT34DmIV4oAuVROROBCNtSP4Cm/f3GAr5AX8k4QwxM+5Fzry6uzGnq0H/l0Hh/mWjdZ6
 ubjpkJRwEVixT70HnLZnS5fZX9z6+CF9+wn1ODIjnnkfDaF/tNKT/18tD9Vm8ubrtSSz
 ttxrXDHoOf+QQjZXm89LP+RtEgITcZHAk0QQcixsf0nQYgq5EHQKhsnXDR5k9iWc2s7M
 T0uw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797543429; x=1798148229;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=iaPzFWnicNN+5sC4nkQDEW1unZsXqq4aoUaAlmZPzjY=;
 b=0V3S2oOfsg4Q+1mlUHOmc4PbhTRZRcfdn4R3P9rCM4IWjRo+T7c6hXJT6RpIVrwH12
 rpC8TbD2N+xqf1MmrYbywGBAEGsxGCT2g9uYJ3maPeObXEKObqcH1xxHWjSRG2PjJQ5K
 uVToPqT9YMENbGzpRkWVLRXX7+G65Xi/51qKp9iYpC8Jf2O82pGIT9Cbz3VnX7dGMZjY
 Yd22hqwo3xkLez7mn+z7pOa2vyyxOwRzJmyiOB72GKkDCL1JtDch9TwmrC2rg6ENHnQn
 orZSpLCNbPNZQvqMsG5Tk6TshosZeoXpIsrlZyI41wMffO/L42ykc6SqUKIdUhzsinoA
 fA7w==
X-Gm-Message-State: AB4q+uGTCB6GDD1NmLBR6+cwGAsRBt0Ya4hyqZHIGqbYP0/tcmcxTzx+
 if8/4tF2Sv7BxVfHryl/0CWdacKNSgkrrbYsb5rw6YdBZIq7EOf4Vk4p
X-Gm-Gg: AZFdTZe6CFSHWYCC9dESz0Ivqsn6Nzob6W2QOi9dxUlow+ZEfEQk36CbUVVOxZH+tTF
 wQypVqB9cPsD/yPWvAYndmQfc8hJF/SUI/IetPKBDP5SN/FJBaAD3py8qvVQBhSdpGk0UfyTeqP
 gg7n1wFByNkEOWkh4zWE3/MsMFhN0rl9irGzvRsky34y4qPXKkHXZuhDHxwQXwWyabB67d0PQZ2
 hl14YnVD1b/NdgpCizqfiUWJmfANGk6OgK535mmMb2s10PnrlNnHIA22vv71dYu+oJDbfxeafBd
 mY0imfMvn+ogoDj4wjtokWaAW9NOs2K7yHQuFJ48jojiSi/w+qWi+FVyS9cLaonIGIdRs7MTxfs
 tTJWn9/eyy6jnnN0toeL2Lyrfllf5kaJdHt9hVJTXfTzSsppDGyH8UsfmTfnjj3r3shzyEu79WF
 jF+2QHEkwvPjdspm3SkOEqpWuuarXwOFrm1QzghAZKd/zYifAha5Hp46JA0GpmrQXKD2JjzE6r3
 UBPI8zSnmw3wkIf5+mAKfttlqUfGLjlopwtxBiGlSvsOKeMYLMfMlcHSicy6icjnHD9ji05lsjn
 me5Qlm630kKll5aFPYGAMRkOe7n7wlRXQvNTq58XV073kZdxr93fK42fFROEX/CxLJv040zLjj6
 BLpPPjBs69VEh6NmmrwBNSQ==
X-Received: by 2002:a05:6102:149e:b0:7d2:d45e:5c9d with SMTP id
 ada2fe7eead31-7dd7cf58741mr70654137.13.1797543428695; 
 Thu, 17 Dec 2026 13:37:08 -0800 (PST)
Received: from ?IPV6:2607:fb90:7605:cbc2:8297:551:6287:3547?
 ([2607:fb90:7605:cbc2:8297:551:6287:3547])
 by smtp.gmail.com with ESMTPSA id
 ada2fe7eead31-7dd76c44ee5sm513459137.2.2026.12.17.13.37.07
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Thu, 17 Dec 2026 13:37:08 -0800 (PST)
Message-ID: <6880214c-02bf-432d-8a34-4495d08f2152@gmail.com>
Date: Thu, 17 Dec 2026 17:37:07 -0400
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
 <70cb2066-524e-404f-a08c-39e273b2a72e@gmail.com>
 <1a9e856de4e4334881e427d633b5b33d0d8528af.camel@nvidia.com>
Content-Language: en-US
From: jed <jedacev07@gmail.com>
In-Reply-To: <1a9e856de4e4334881e427d633b5b33d0d8528af.camel@nvidia.com>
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

Thanks! I'll follow up after the New Year. Enjoy your vacation!

On 12/17/26 2:36 PM, Timur Tabi wrote:
> On Thu, 2026-12-17 at 14:18 -0400, jed wrote:
>> Hi Timur,
>>
>> Thanks for getting back to me. Just to clarify, I'm targeting the
>> standalone FECS and GPCCS firmware on GV100 here. Nouveau doesn't use
>> GSP-RM on Volta, which is why I went with R580, the last driver branch
>> supporting it.
> Ah, in that case, very little of what I said applies!
>
>> The twelve files would add about 83 KiB uncompressed. The images
>> currently in linux-firmware date back to August 2017, while the ones I
>> found in 580.196.11 date to January 2025.
>>
>> Would NVIDIA be willing to publish those images? I had a look at
>> extract-firmware-nouveau.py, but it appears to target GSP-RM. Is there a
>> separate tool for extracting firmware for pre-Turing GPUs?
> Ah, that's a big question to ask right before I go on vacation.
>
> There's no such tool to my knowledge.  For pre-GSP firmware, someone else in the company handled
> that in the past, and I believe the process was mostly manual and required legal approval in
> advance.
>
> You might be able to hack up the script to extract the images you do want, if you can find them
> in the openrm source code.  I'm currently not in a position to look that up.
>
> Remind me after the New Year, and I will help you out.
