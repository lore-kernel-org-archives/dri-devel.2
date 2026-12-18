Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96A51606A32F
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 17:38:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fTsRmJIT
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0719710E4C9;
	Fri, 18 Dec 2026 17:38:02 +0000 (UTC)
Received: from mail-oo2-f9.google.com (mail-oo2-f9.google.com [74.125.231.137])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B149C10E4C9
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 17:37:55 +0000 (UTC)
Received: by mail-oo2-f9.google.com with SMTP id
 006d021491bc7-71bc47a6759so707911eaf.0
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 09:37:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797615475; x=1798220275; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=Wxij8UoasxR1pPWG2IQ+aayDBsJ0tjizETEHYYHi6XM=;
 b=fTsRmJITrQU9jzdA9rGR5dHKrHlpHNE6TiXWg6sObyVvv5G/ULrFL4wAC+eXLeVUQS
 J7R1iKZlAlh848OCh1uBHAXDM/tMdkPzh4D68tixSI4aLK0iNNGsDmc24DwhahVkQKrq
 kPqZ83fGfI4/5Bj0B14hunfbr+DQLxUgrTe3cdZ02HVTBeGGEE8rSUFHkUJxe1cWRp4L
 DFoVHJv6icTIO7HtdH1WlHaxtblcW0jKJVFtnJGQ//EeJsCYpmcPLj04krSPxKpoo/Fd
 ZSl1WPLw8oZdkqCJHYOeVFffNBp/66cFQI4C9JbCp8DWyVNekJHps3yUmO9nNsfbqEiI
 481w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797615475; x=1798220275;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Wxij8UoasxR1pPWG2IQ+aayDBsJ0tjizETEHYYHi6XM=;
 b=h44P8RXHkrYv7LceHa91i9t/RSnjzr1CvVQi3zmQFyNJ3gubpN+WRFem0lLpay1PCR
 e7ZeQ+h00E2qdbOW4A76P54LBaQd11b/MSD1Jaxx5volALsCGNeslS/3rQRliH30iHFb
 2zIFz59XU21rrcTB8Qbqj5q8hcTQlgG1Qag2uXOmCM6loOpv4Kmq154hnbIeVxgHWyNW
 sp6Lh3gnlDT74HsaJL4LgJfU9h20/XDxS/5UkuGEyajK0U7LQNZFNy18cRyzw8Q8Wx2u
 110h4IRjlgCoyIIYNqHhbW+wC/DsyL61A3/Dh3EUujuFoVtkknKa4TCkvRnXgdiIOrdo
 ym3Q==
X-Forwarded-Encrypted: i=1;
 AL+hErES12IfuPKbNDsy9i3IYCupbtAS3W69hCzx4/bZwAespPM2arRouow1TC+ma5e192YoUTqf892H65g=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uEFXuErZOfXJ/xbqDMSTXNulMdOzT8FxggbZ/Y0Vctn3dssxqso
 riBkjopMXKO9qWOpeMg5wiBlZF+2gy3kH9nu732a7WGhYQDOjafl7wx3
X-Gm-Gg: AZFdTZcp039/js1AgtRl0qSqNUQ2F8eGNtMvx8kQWWTL43z3m5nF9VnLwk+srtOHBIU
 088Oz7Mo5ozFN+RJMcnBuMoRSvFXjj4R/sxw2NWVyprTcDlz2/MC/6/NcAJWlQ0fWFnsHiKQmyZ
 ES4qhoNveJ1wEl/9TypT2voUEgogHdO8OFH1rP8q8Js27Os34PTJdCI62+34nbwF/UKeajAoINp
 75J8bufVB/u1pB/uPnKenwZusF30hejZZHHhz4CrHFGRdGZhLVLfngB7WXXCNaT487HPtt3d9ih
 lL1UkvF9hsWKh1TKWRv00W8kVG0CjrvavKotpWaysUj3vAIi/qDxMOBvtxcHRo3C3Ku9svnHg4Z
 th10PDhnqSlrxkCJDPwkg75b1Pn+BxvXpjpXzaBco/NZWOMk7FmtTqM8Z7lA1rqRwrRgo+XYFT1
 5CowF4tLeKW3f6vhcx5JHiPSeedL4SOYGMqMsddPHd44kfxSPCR6Y/HaXOdL5ZAZf7PR3qb3FqJ
 21HD+G/KmtO9nOwXXXSXbq1Z2dENpQU4JtRNexwRTg11K14IhWODD/n+PLHvYYcPsKjmi/K87ab
 p3vrGErhE/pZI2Z/PdoCFFfI4MCO40U5wWeYdE3XiEfKTwmID72HRPB/GA0gLaI5sxE=
X-Received: by 2002:a05:6820:150a:b0:700:52ae:7e4a with SMTP id
 006d021491bc7-725da69df0amr4084215eaf.71.1797615474709; 
 Fri, 18 Dec 2026 09:37:54 -0800 (PST)
Received: from ?IPV6:2600:8804:5716:d800::591a? ([2600:8804:5716:d800::591a])
 by smtp.gmail.com with ESMTPSA id
 006d021491bc7-71dfa147cfdsm11226863eaf.2.2026.12.18.09.37.53
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Fri, 18 Dec 2026 09:37:54 -0800 (PST)
Message-ID: <c5817930-2cad-450a-a7dc-48889b9f5eb9@gmail.com>
Date: Fri, 18 Dec 2026 11:37:52 -0600
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] PCI/PME: Clear stale Root Port PME on runtime resume
To: Bjorn Helgaas <bhelgaas@google.com>, "Rafael J. Wysocki"
 <rafael@kernel.org>, Priyank Rathod <rathodpriyank@google.com>,
 Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
Cc: Priyank Rathod <rathodpriyank@google.com>, Lukas Wunner
 <lukas@wunner.de>, Mika Westerberg <westeri@kernel.org>,
 Lyude Paul <lyude.paul@maintainer.cc>,
 "Derek J. Clark" <derekjohn.clark@gmail.com>,
 Mark Pearson <mpearson-lenovo@squebb.ca>, Timur Tabi <ttabi@nvidia.com>,
 John Hubbard <jhubbard@nvidia.com>, linux-pci@vger.kernel.org,
 linux-pm@vger.kernel.org, linux-acpi@vger.kernel.org,
 linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org,
 nouveau@lists.freedesktop.org, stable@vger.kernel.org
References: <20261217-clear-root-pme-d3cold-v2-1-0180141b1de2@gmail.com>
Content-Language: en-US
From: Ryan Brue <ryanbrue.dev@gmail.com>
In-Reply-To: <20261217-clear-root-pme-d3cold-v2-1-0180141b1de2@gmail.com>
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

Hi Krishna and Priyank,

Thank you both for the reviews. Since you're suggesting different 
directions, I'm not sure which one to take. I'd like to hear the 
maintainers' preference before sending a v3.

I tried Krishna's suggestion, and added a DECLARE_PCI_FIXUP_RESUME quirk 
for the AMD Phoenix GPP Bridge [1022:14ed]. It clears PMEs that have the 
port's Requester ID, and waits while PME Pending is set (bounded), and 
leaves any other PME to the PME driver. On my 16APH8 this does fix the 
problem, the dGPU stays in D3cold, including across s2idle. When the 
fixup runs, Root Status already reads 00030009 (the stale PME plus 
another one pending), and it clears both.

Priyank's concerns about the quirk are fair. It would apply to every 
system with that Root Port, and it doesn't synchronize with data->lock. 
The port only uses its own Requester ID for its own PMEs, and it's 
resuming anyway. So on other systems, clearing one costs at most that 
wakeup's accounting. The race would have to have a real PME queued 
behind a stale one at the moment of resume, and that PME would only be 
delayed until the device sends it again.

The alternative is to fix it in the PME driver under data->lock and give 
anything other than the stale PME to the work item, as Priyank 
suggested. That's close to what v1 did, and covering the suspend 
interactions there (a runtime PM reference, flushing on system suspend) 
made it noticeably more complex.

The alternative is to fix it in the PME driver under data->lock

I'd like Bjorn and Rafael's input if possible. Would you prefer the 
quirk or a fix in the PME driver?

On the pme_poll: as Priyank said, it polls the PMCSR of the devices 
below the port, so it wouldn't clear Root Status.

Thanks for the probe() note Priyank, I'll fix it if the fix ends up in 
the PME driver.

Best Regards,
Ryan Brue
