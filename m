Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45EAE606A31D
	for <dri-devel@archiver.kernel.org>; Thu, 17 Dec 2026 23:21:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sESvlgZM
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6CCDC10F103;
	Thu, 17 Dec 2026 23:21:45 +0000 (UTC)
Received: from mail-oo2-f6.google.com (mail-oo2-f6.google.com [74.125.231.134])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5E32210F107
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 23:21:39 +0000 (UTC)
Received: by mail-oo2-f6.google.com with SMTP id
 46e09a7af769-862990b7bbbso513378a34.0
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 15:21:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797549698; x=1798154498; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=H9RHuiaI7mP7iM2mOyseCVPoqQCbYgj3832BFVjesik=;
 b=sESvlgZM5Nj4/WNs8d3KzbgXia7XF1oGAeefl5FF0jToMaV1COIAxk4MIliRMMjw59
 BKDZNs1LkWHZV8iQwWIZtvmKro94ZhbP+p+6mosIjeWYo9jmafehVT6G0/GaTW7TIp6u
 SVUrm4r4GfABYx+Cgmha6em8W3uqvEf31fRixpMuiRZJVsuBgtFwzFmq6DI0Ep8iaT6/
 Nh+yIQXqdoml2qRP3ozPiRRtifql9ViYweGgm9jauO6IARrZWy3igEsAJEOdFz5yV4VF
 NEC8LP9MxcUjcIolMnQxROvbtWYYQl6FqqAyp4pNGEGyBaW8CRj7twH31f65kbK1ncw6
 CySg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797549698; x=1798154498;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=H9RHuiaI7mP7iM2mOyseCVPoqQCbYgj3832BFVjesik=;
 b=OF9z83qWn/ZJUPADZlJX2KQY8EWpeROjujyPow0X7e3VAB0FiPM3MTk3jWqZWH5Cq2
 4WuK056kozZwH5LXcItMkayZR9Y1tniY4uV+yqbaE4tIve3R+8c9RqaB5/OiX25uLaRy
 YdU5Zz92LcOHNEnhH+Q443da1EKbkfTWBjmBB6dm6uGzEV9LlPduF4afLxXNE+11W/k0
 nOsiskt0ZYcThjzZMJqnPJ3r2HdXqndt2hL5gm3l499fP+SgDSbGDMplOEE+tdUz5seT
 rRHzYwhsk0Yt3cp/BGfjNj6JP3BvrhE0cgp0CBUhqASVkRWZu9QjJG5P8l0hpjcWW4k/
 ag0Q==
X-Forwarded-Encrypted: i=1;
 AL+hErFs1VAtEsm0f2JyvhPUJGVw5vjg5Fi+pt5mdGnBIG/kRqHRAHnETjoWDmp7HWnB3YI7esky9NlmbOc=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHO4jGWsFVuPBz2E1eCpYGApRXsm4xsYDT7dbU2mdcqwCcimQHf
 untC4QtGTaVAfl2MsrcOfyywkmJ2bfrtyQ1AybwADSKFr7e3h6RBYCkD
X-Gm-Gg: AZFdTZc4ubcdRCy88ttflOEm1GCMwUcbZG21srSaj31aNYhpldQc7NfPfOJuIDimJ5I
 7nw9gVSRYZAK0mZj0QknyklIDWOArroYt7gt8L7JohwitBXVhivddwCcICdh/TqHRFANrcqNAOZ
 TXq/1lqLqgH7CPse+01bnowxDv+XRUFCd9nL7N1YBA2f3U1EeZT+rR3DKuRRDjFggoGdsvhAJc1
 zHGRl4LS0rMGtbxZgr+VPUtPw0YTWBbx7+N/khrrNy74Ey61gfOO84vkx+4R9xqHe1GlNfA8ort
 V+oZfdtvLirHjZckvOtqNHGG9KpGGKf5CiC+YGVDoPj0i8V4+517BxYyBtEZzIqh+FRc1D/OMI0
 XcEdQ/MzAFznmOzX0u7S/MYHr1vvxXOYFNq3F9HVDcssHd1E+30HPLWr1BBeUjrwzuxHHkf1g7r
 hPhb1VyOtGlXReQryPNRH8aqsQgr/KqmZFAtd15pfjz5/ed9yFoK28ODvXJy6WQB98jXHKM0Njt
 hyNt1SVCNWVSf+cvM38GvGLvpZhH/swn0pD+SD0uepsk4TfMghpWwv1NfhV/5/jT1X9kHwyIIHF
 Cw0v77sr+0YmpGWFOcLMx2USr8f6dhRGUNVmSIAXorf9dM48P8oj6cQe3ppf0eMqf9g=
X-Received: by 2002:a05:6820:5284:b0:720:ab02:c5c2 with SMTP id
 006d021491bc7-725dde2b1d8mr2144745eaf.31.1797549698457; 
 Thu, 17 Dec 2026 15:21:38 -0800 (PST)
Received: from ?IPV6:2600:8804:5716:d800::591a? ([2600:8804:5716:d800::591a])
 by smtp.gmail.com with ESMTPSA id
 46e09a7af769-8659617e1b6sm10035223a34.13.2026.12.17.15.21.34
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Thu, 17 Dec 2026 15:21:37 -0800 (PST)
Message-ID: <a207123a-197e-4dd3-af21-2097080c6f11@gmail.com>
Date: Thu, 17 Dec 2026 17:21:33 -0600
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] PCI/PME: Handle PMEs without an interrupt on runtime
 resume
To: Priyank Rathod <rathodpriyank@google.com>
Cc: Bjorn Helgaas <bhelgaas@google.com>, "Rafael J. Wysocki"
 <rafael@kernel.org>, Lukas Wunner <lukas@wunner.de>,
 Mika Westerberg <westeri@kernel.org>, Lyude Paul <lyude.paul@maintainer.cc>,
 "Derek J. Clark" <derekjohn.clark@gmail.com>,
 Mark Pearson <mpearson-lenovo@squebb.ca>, Timur Tabi <ttabi@nvidia.com>,
 John Hubbard <jhubbard@nvidia.com>, linux-pci@vger.kernel.org,
 linux-pm@vger.kernel.org, linux-acpi@vger.kernel.org,
 linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org,
 nouveau@lists.freedesktop.org, stable@vger.kernel.org
References: <20261217-clear-root-pme-d3cold-v1-1-c3f824b84340@gmail.com>
 <sashiko-outbox-274606@kernel.org>
 <151ac8f7-523f-420a-a952-275258fdb9db@gmail.com>
 <20261217180611.1137866-1-rathodpriyank@google.com>
 <b7f82a7b-d37a-476a-a822-e520f4aff31c@gmail.com>
 <20261217214551.2086490-1-rathodpriyank@google.com>
Content-Language: en-US
From: Ryan Brue <ryanbrue.dev@gmail.com>
In-Reply-To: <20261217214551.2086490-1-rathodpriyank@google.com>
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
X-Spam-Status: No, score=-4.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/17/26 3:45 PM, Priyank Rathod wrote:
> Hey Ryan,
>
> On Thu, 17 Dec 2026 13:57:49 -0600, Ryan Brue wrote:
>> I did have to clear it in a small bounded loop, because the pending PME
>> doesn't raise an interrupt here. If Root Status is 00030009 on resume,
>> clearing it once gives 00010009, the port's interrupt count doesn't
>> change, and the port keeps waking up. Clearing it again fixes that.
>>
>> One question though: pci_pm_bridge_power_up_actions() only runs when
>> resuming from D3cold. From D3hot, could this lose a PME that the port
>> reports on behalf of a conventional PCI device? If that matters, would
>> you limit this to D3cold if it were you?
> On 0x00030009: bit 17 is PME Pending (PCIe r7.0 7.5.3.14), so clearing
> PME Status once lets hardware promote the queued PME into bit 16
> immediately. Doing a small bounded loop under data->lock makes sense —
> just re-check PCI_POSSIBLE_ERROR(rtsta) and
> FIELD_GET(PCI_EXP_RTSTA_PME_RQ_ID, rtsta) == pci_dev_id(port) on each
> pass so a queued downstream PME isn't swallowed.
>
> For D3hot vs D3cold: pci_pm_default_resume_early() already sets
> port->current_state to PCI_D0 before pm->runtime_resume runs, so
> pcie_pme_runtime_resume() can't see prev_state directly anyway. If you
> want to preserve conventional PCI PMEs from D3hot too, you could call
> pcie_pme_walk_bus(port->subordinate) under down_read(&pci_bus_sem) right
> after dropping data->lock (guarded by `if (port->subordinate)` since
> RCECs also bind pcie_pme). It only touches non-PCIe children with
> PMCSR.PME_Status set, doesn't clear port->pme_poll, and avoids any
> async workqueue races.
>
> Thanks,
> Priyank


Thanks, that makes sense. v2 clears it in a bounded loop and then walks 
the bus as you suggested, only when a PME was cleared. Resuming from 
D3cold already takes pci_bus_sem in pci_bridge_wait_for_secondary_bus() 
and pci_resume_bus() so this doesn't add a new kind of nesting. I'll 
send it shortly, now that I've tested it fully.

Best regards,
Ryan Brue

