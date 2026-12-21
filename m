Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 239D4606A338
	for <dri-devel@archiver.kernel.org>; Mon, 21 Dec 2026 06:07:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=J9sin52w
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 960C510E246;
	Mon, 21 Dec 2026 06:07:29 +0000 (UTC)
Received: from mail-oo2-f9.google.com (mail-oo2-f9.google.com [74.125.231.137])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 415DB10E012
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 06:07:23 +0000 (UTC)
Received: by mail-oo2-f9.google.com with SMTP id
 006d021491bc7-720041f1898so1268959eaf.0
 for <dri-devel@lists.freedesktop.org>; Sun, 20 Dec 2026 22:07:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797833242; x=1798438042; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=fdSJcf0hsFNF0yw9jcAtOCpA8yNGbzPlqDgiurC+k0c=;
 b=J9sin52w+GBykKz0pZGv9nP/0facN5GRcZuQyg3Zz8osFaeNzUWVqBxpArLbjNVTW7
 nQTiyMLm7UNag4J64SOg3SgJFXkNaJxm/1dF5EatCxyZeRMB6cp7ELN79Mk4oxLwKjew
 eZKWqi8q5tTbrqmOaROiYTIIt/hxL4tZ8QZvvjdvWNrZWwn78qaRPezVRIQuRzd33/Pk
 mEfuI5SuLOU3u/LxOcVOQ1rKQFFOWPrQqV38yJ1cOXPNM4atT+7fUEw7xeSx89sFJpMC
 Bcs52e8Dx/pURfszcw+032fwFGJdtwEr0HYfNC9TlWS3xuGWB2zIQ+l84BY3SmxOHQW0
 pUBQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797833242; x=1798438042;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=fdSJcf0hsFNF0yw9jcAtOCpA8yNGbzPlqDgiurC+k0c=;
 b=2pT6n+y4O1FTx9hQW1zzV7N+WPNF/AUuE1PG0UhJDeoxHkGNhP/cznFlX9W6lq9HBV
 p9yNxUTgxjE9q3EmTiEg5Q6t+9cguqIoWfQgCLXzP61U2WXc4eDjpc3pR6LAggqIhVkA
 eYJVZ+eCRnJ3s7PaT6+of8xfrrElOVsOORFTBILmYscGCXtxotoG6TAmVGxi9v+U02Ha
 NmBbsxEBNNU7eed9rWW2koKijQ/DzmLNyeRhG0ah615j3bTJvcSF8mwIhWBBR2Fz1P3m
 9W2lmnLMZncHekvMTArBVtKy4/rY49XX8rloms/slUkJHF3IkLxmw51Hw9JY79dFakHT
 V+EA==
X-Forwarded-Encrypted: i=1;
 AL+hErFjGjonqJhfUyiiorR9nl67jLOW8QyG6FseWNto/zPStgQVQThIAmq1F8rg6mwohQhhxU4yPvx9t2o=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uH+QpSKe4XWBl4iP2BxP33lMO777BIBtbhtjbvdxsqW61GGEpoR
 yB6GFmTqZgVU4aC08J/8n29XCnTKYb+uOFPxpcV8hHWBHZgWiiBFFd5VmG8vElTbgEM=
X-Gm-Gg: AZFdTZfH7IHwzRcKP6jXVqWA6Z4LdJu8GqZHRL2d67ZiD0lvae1kggGVS87xz6iLwHj
 2fRdbne2WsedrMCW34PpVtp0wgrtPawVIxCb83Fe/3F15hXXhK0UucYMpS0/gtYneNh8/XrUX5L
 G4LjKHryZ3zJjNP34wxkf/MN3UDOTXAlFLW7W7uy6/hwZliKVGsa++3nPIOkzR0o4tXL1B80UOy
 +TajlvdEpvixcFiL8aneRNCnXLQfSJJtE9ZFG1p2zRbkPmICwSgUXq5n0cEzqYDni9mSTQS/5WC
 7a8Xz9qZcfA29huW6SPSTQRjSutr1iastCFRm58bF0Q0ZbFC8memSUEOcxEh127uSUtG9N4BPLe
 2VeAxan918H7VAQr0DgQ6b+o/csi3h/5yWLDlnN3p8jcumcvUryqm6B2QGmQMZaKoucQMVgOg1T
 3v2gAgvD/ATkgwKIUJoaZ4aaQHzJ7cdnf5jxpLmbmIV4GmjW0kchjlUPsRBPjReCyjHPB9YCmZV
 3urMI6+ulPFekS3UVsmjAulizrp7d5Rs5R3Bl7N1GpOC+KZi1M/2v/ug3aSGcofILt/W4eBMOZ/
 2PPBNyeJSfuADpl554EPRo8pDx1d9ntsXiauOmpa+VLsY3Nnrtokp2L+VQ==
X-Received: by 2002:a05:6820:c746:b0:71b:87e7:4f61 with SMTP id
 006d021491bc7-72ec7f9d0f4mr3655639eaf.44.1797833242468; 
 Sun, 20 Dec 2026 22:07:22 -0800 (PST)
Received: from [192.168.0.118] ([50.26.120.197])
 by smtp.gmail.com with ESMTPSA id
 006d021491bc7-732d3ee8ac4sm2301395eaf.8.2026.12.20.22.07.20
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Sun, 20 Dec 2026 22:07:22 -0800 (PST)
Message-ID: <58dc189a-b26c-4963-b6e8-3870c093f5f4@gmail.com>
Date: Mon, 21 Dec 2026 00:07:20 -0600
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3] PCI: Clear stale PME Status on AMD Phoenix Root Ports
 on resume
To: sashiko-reviews@lists.linux.dev
Cc: linux-pci@vger.kernel.org, dri-devel@lists.freedesktop.org
References: <20261220-clear-root-pme-d3cold-v3-1-33c1e56f44af@gmail.com>
 <sashiko-outbox-280994@kernel.org>
Content-Language: en-US
From: Ryan Brue <ryanbrue.dev@gmail.com>
In-Reply-To: <sashiko-outbox-280994@kernel.org>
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
X-Spam-Status: No, score=-4.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

These are the trade-offs from the cover letter.

 > [Severity: Medium]
 > As reported by Priyank Rathod on v2 [1], does returning here on a 
non-port
 > Requester ID or breaking out after STALE_ROOT_PME_TRIES leave
 > PCI_EXP_RTSTA_PME stuck asserted?

Without this patch, a PME behind the stale one isn't serviced either, so 
this isn't a regression. In testing the promoted PME always had the 
port's Requester ID, and the retry limit was never hit. Handing other 
PMEs to the PME driver would need data->lock, i.e. a PME driver change.

 > [Severity: Medium]
 > Can clearing PCI_EXP_RTSTA_PME when the Requester ID matches the Root 
Port
 > silently drop wakeups from downstream conventional PCI devices?

00:01.1 only has a PCIe link to the GPU, so there are no conventional 
PCI devices directly below it, and the quirk only applies to [1022:14ed].

 > [Severity: Medium]
 > As reported by Priyank Rathod on v2 [1], can pcie_clear_root_pme_status()
 > here race with pcie_pme_work_fn() and wipe out a newly promoted 
downstream
 > PME?

This needs a real PME to arrive during the port's resume while a stale 
one is queued; at worst it's delayed until the device resends it.

Let me know if I'm wrong about any of this. Feels like I can't ever 
fully satisfy Sashiko ;D

Best Regards,
Ryan Brue
