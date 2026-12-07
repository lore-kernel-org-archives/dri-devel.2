Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11C9C606A32D
	for <dri-devel@archiver.kernel.org>; Mon,  7 Dec 2026 10:15:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=safypGgo
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5AF1810E530;
	Mon,  7 Dec 2026 10:15:06 +0000 (UTC)
Received: from fanzine2.igalia.com (fanzine2.igalia.com [213.97.179.56])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 955D710E530
 for <dri-devel@lists.freedesktop.org>; Mon,  7 Dec 2026 10:15:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=igalia.com; 
 s=20170329;
 h=Content-Transfer-Encoding:Content-Type:From:Cc:To:Subject:
 MIME-Version:Date:Message-ID:From:Reply-To;
 bh=dHyO7Js9BYU3evWFpPLJKBg6OyMxTp4dMOa9DISzVZ0=; t=1796638500; x=2111998500; 
 b=safypGgoRyet+QIibOpJX1aHiG1cqxZXVbpO/TzYvMiTfc44vob1MEFYAE+0b4bZo05sFxhCYnI
 Ph94kdegti1eSdKGS43p3yCJ7LfLXF58O42iqCoQyhA4usNt1gbkMbjKA611WJM+QW6IKNx1oUDum
 +5XKB27qoqJQwHbHSMHx0rOziTvwjxAq2EoijfMkGir/4CUGqL2UG/jR7t2Jt4QmkM0Y1CrlWaHoJ
 00L7KqqGk7OQhU3q+tmyJZ7JHW+fFTYrLyEGkTcINSyagYI8itWSH24jJl0ytny6C7icavP9cEhwb
 PxNIu45TsO7vWykyWh0u2N+JPQUA9Ee2IWqg==;
Received: from [81.79.79.1] (helo=[192.168.0.116])
 by fanzine2.igalia.com with esmtpsa 
 (Cipher TLS1.3:ECDHE_X25519__RSA_PSS_RSAE_SHA256__AES_128_GCM:128) (Exim)
 (envelope-from <tvrtko.ursulin@igalia.com>)
 id 1xaVkI-00000002zCd-0g5d; Mon, 07 Dec 2026 11:14:58 +0100
Message-ID: <b30b3ba1-34a2-4e2f-860f-5aa43bc6bc6c@igalia.com>
Date: Mon, 7 Dec 2026 10:14:57 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 06/10] drm/sched: Disallow initializing entities with
 un-initialized schedulers
To: Sidong Yang <sidong.yang@furiosa.ai>
Cc: dri-devel@lists.freedesktop.org, kernel-dev@igalia.com,
 =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>,
 Danilo Krummrich <dakr@kernel.org>, Matthew Brost <matthew.brost@intel.com>,
 Philipp Stanner <phasta@kernel.org>, Tomeu Vizoso <tomeu@tomeuvizoso.net>
References: <20261203140128.6813-1-tvrtko.ursulin@igalia.com>
 <20261203140128.6813-7-tvrtko.ursulin@igalia.com>
 <20261205042034.344594-1-sidong.yang@furiosa.ai>
Content-Language: en-GB
From: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>
In-Reply-To: <20261205042034.344594-1-sidong.yang@furiosa.ai>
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
X-Spam-Status: No, score=-6.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,HK_RANDOM_FROM,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On 05/12/2026 04:20, Sidong Yang wrote:
> On Thu, Dec 03, 2026 at 02:01:24PM +0000, Tvrtko Ursulin wrote:
>> I do not *think* any of the drivers relies on this inverted initialization
>> order but it needs more eyes for sure.
> 
> accel/rocket can hit this while it probes: rocket_probe() increments
> num_cores before drm_sched_init() runs for that core, and
> rocket_job_open() lists num_cores schedulers. An open() in that window
> succeeds today and returns -EINVAL with this patch.
> 
> I reproduced it on a ROCK 5B+ by polling open() while the module loads,
> with only this patch's check backported to a 7.2 kernel.
> 
> This is for rocket to fix. I'll send a patch.

Thank you for spotting this and for working on it, and for copying me on 
the patches. I am keeping an eye on it and will hold of with this series 
until rocket is sorted.

Regards,

Tvrtko

